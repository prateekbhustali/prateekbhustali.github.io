# frozen_string_literal: true

# Liquid filter `enrich_pub` for the Publications page.
#
# Give it a publication entry from the front matter of _tabs/publications.md. Everything that can be read
# from its BibTeX (authors, year, title, venue, link, abstract, APA citation) is filled in automatically.
# Anything written explicitly in the entry wins over the automatic value.
#
# Usage in a template:  {% assign pub = raw_pub | enrich_pub %}

module Jekyll
  module PublicationFilters
    ACCENTS = { '`' => "̀", "'" => "́", '^' => "̂", '~' => "̃", '"' => "̈" }.freeze

    def enrich_pub(entry)
      pub = entry.dup
      src = pub['bibtex'].to_s
      return pub if src.strip.empty?

      bib = parse_bibtex(src)
      return pub if bib.nil?

      f = bib[:fields]
      authors = split_names(f['author'])
      editors = split_names(f['editor'])
      year    = clean(f['year'])
      title   = clean(f['title'])
      venue   = clean(f['journal'] || f['booktitle'] || f['publisher'])
      doi     = clean(f['doi'])&.sub(%r{\Ahttps?://(dx\.)?doi\.org/}i, '') || (bib[:key] =~ %r{\A10\.\d{4,}/} ? bib[:key] : nil)
      link    = doi ? "https://doi.org/#{doi}" : clean(f['url'])

      names = authors.map { |a| display_name(a) }
      # `equal_contribution: 3` puts a * after the first three authors and sets `equal_note` for the template
      n_equal = pub['equal_contribution'].to_i
      if n_equal.positive?
        names = names.each_with_index.map { |nm, i| i < n_equal ? "#{nm}*" : nm }
        pub['equal_note'] ||= 'Equal contribution'
      end
      pub['authors']  ||= join_names(names)
      pub['year']     ||= year
      pub['title']    ||= title
      pub['venue']    ||= venue
      pub['url']      ||= link
      pub['abstract'] ||= clean(f['abstract'])
      pub['citation'] ||= apa(bib, authors, editors, year, title, venue, doi, link)
      # shown under Cite in the usual layout; the abstract has its own box, and a DOI makes `url` redundant
      skip = doi ? %w[abstract url] : %w[abstract]
      pub['bibtex'] = format_bibtex(bib, skip: skip)
      pub
    end

    private

    # ---------- BibTeX parsing (one entry) ----------

    def parse_bibtex(src)
      m = src.match(/@(\w+)\s*\{\s*([^,\s]+)\s*,/)
      return nil unless m

      fields = {}
      spans = {}
      names = {}
      i = m.end(0)
      n = src.length
      loop do
        i += 1 while i < n && src[i] =~ /[\s,]/
        break if i >= n || src[i] == '}'

        fm = src[i..].match(/\A([A-Za-z][\w-]*)\s*=\s*/)
        break unless fm

        start = i
        name = fm[1].downcase
        i += fm[0].length
        value, i = read_value(src, i)
        i += 1 while i < n && src[i] =~ /[ \t]/
        i += 1 if i < n && src[i] == ','
        fields[name] = value
        names[name] = fm[1]
        spans[name] = [start, i]
      end
      { type: m[1].downcase, raw_type: m[1], key: m[2], fields: fields, spans: spans, names: names }
    end

    def read_value(src, i)
      n = src.length
      if src[i] == '{'
        depth = 0
        j = i
        while j < n
          depth += 1 if src[j] == '{'
          if src[j] == '}'
            depth -= 1
            break if depth.zero?
          end
          j += 1
        end
        [src[(i + 1)...j], j + 1]
      elsif src[i] == '"'
        j = i + 1
        depth = 0
        while j < n
          depth += 1 if src[j] == '{'
          depth -= 1 if src[j] == '}'
          break if src[j] == '"' && depth.zero? && src[j - 1] != '\\'
          j += 1
        end
        [src[(i + 1)...j], j + 1]
      else
        j = i
        j += 1 while j < n && src[j] !~ /[,}]/
        [src[i...j].strip, j]
      end
    end

    # Re-prints an entry in the layout people usually see:
    #   @type{key,
    #     field = {value},
    #     ...
    #   }
    def format_bibtex(bib, skip: [])
      rows = bib[:fields].reject { |name, _| skip.include?(name) }
      label = ->(name) { bib[:names][name] || name }
      width = rows.keys.map { |n| label.(n).length }.max.to_i
      lines = rows.map { |name, value| "  #{label.(name).ljust(width)} = {#{value.gsub(/\s+/, ' ').strip}}" }
      "@#{bib[:raw_type]}{#{bib[:key]},\n#{lines.join(",\n")}\n}"
    end

    # ---------- text helpers ----------

    def clean(text)
      return nil if text.nil?

      t = text.dup
      t.gsub!(/\\([`'^~"])\s*\{?([A-Za-z])\}?/) { ($2 + ACCENTS[$1]).unicode_normalize(:nfc) }
      t.gsub!('\\&', '&')
      t.gsub!(/\\textit\{([^}]*)\}|\\emph\{([^}]*)\}/) { $1 || $2 }
      t.gsub!(/[{}]/, '')
      t.gsub!('--', '–')
      t.gsub!(/\s+/, ' ')
      t.strip!
      t.empty? ? nil : t
    end

    # "Last, First and First Last" -> [["First", "Last"], ...]
    def split_names(field)
      return [] if field.nil?

      field.split(/\s+and\s+/).map do |raw|
        name = clean(raw).to_s
        if name.include?(',')
          last, first = name.split(',', 2).map(&:strip)
        else
          parts = name.split(' ')
          last = parts.pop.to_s
          first = parts.join(' ')
        end
        [first, last]
      end
    end

    def display_name(name)
      "#{name[0]} #{name[1]}".strip
    end

    def initials(first)
      first.split(/[\s]+/).reject(&:empty?).map do |p|
        p.split('-').map { |q| "#{q[0]}." }.join('-')
      end.join(' ')
    end

    def join_names(list, sep: ', ', last: ' & ')
      return list.first.to_s if list.size <= 1

      "#{list[0...-1].join(sep)}#{last}#{list.last}"
    end

    # ---------- APA 7 style citation ----------

    def apa_list(names)
      return names.first.to_s if names.size <= 1

      "#{names[0...-1].join(', ')}, & #{names.last}"
    end

    def apa(bib, authors, editors, year, title, venue, doi, link)
      f = bib[:fields]
      names = authors.map { |first, last| "#{last}, #{initials(first)}".strip }
      auth = apa_list(names)
      parts = []
      parts << "#{auth} (#{year})." unless auth.empty?
      parts << "#{title}." if title
      pages = clean(f['pages'])
      vol = clean(f['volume'])
      if bib[:type] == 'article'
        src = [venue, vol, pages].compact.join(', ')
        parts << "#{src}." unless src.empty?
      else
        if editors.any?
          eds = editors.map { |first, last| "#{initials(first)} #{last}".strip }
          label = editors.size > 1 ? 'Eds.' : 'Ed.'
          parts << "In #{apa_list(eds)} (#{label}), #{clean(f['booktitle'])}#{pages ? " (pp. #{pages})" : ''}."
        else
          parts << "In #{clean(f['booktitle'])}#{pages ? " (pp. #{pages})" : ''}." if f['booktitle']
        end
        parts << "#{clean(f['publisher'])}." if f['publisher']
      end
      parts << (doi ? "https://doi.org/#{doi}" : link) if doi || link
      parts.join(' ')
    end
  end
end

Liquid::Template.register_filter(Jekyll::PublicationFilters)
