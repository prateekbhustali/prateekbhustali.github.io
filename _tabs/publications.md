---
# the default layout is 'page'
title: Publications
icon: fas fa-book
order: 3

# ───────────────────────────────────────────────────────────────────────────
# ADDING A PAPER: copy the block below and paste the paper's BibTeX under `bibtex:`.
# Papers are show in the order listed here.
#
# Read from the BibTeX:
#   authors, year, title, venue (journal or booktitle), abstract, APA citation,
#   and the title link (the DOI; the `url` field if there is no DOI).
#
# Optional. If left out, the button or row is simply not shown:
#   pdf:        PDF button
#   code:       Code button (repository link)
#   images:     figure row under the venue (src, alt, width, height in pixels)
#   venue_url:  makes the venue a link
#   equal_contribution:  number of first authors marked * ("Equal contribution"), e.g. 3
#
# Optional overrides. Only needed to replace what the BibTeX gives:
#   title, authors, year, venue, url, abstract, citation
# ───────────────────────────────────────────────────────────────────────────
publications:
  - pdf: https://arxiv.org/pdf/2612.32677
    code: https://github.com/AI-for-Infrastructure-Management/imp-act
    equal_contribution: 3
    venue: arXiv preprint
    bibtex: |
      @article{hettegger2026impact,
        title         = {{IMP-act}: {JAX}-Accelerated Multi-Agent Reinforcement Learning Benchmarks for Scaling Infrastructure Management Planning},
        author        = {Hettegger, Daniel and Bhustali, Prateek and Morato, Pablo G. and Metwally, Ziead and Koutas, Daniel and Arcieri, Giacomo and Hlaing, Nandar and Bhattacharya, Ashmita and Straub, Daniel and Papakonstantinou, Konstantinos G. and Andriotis, Charalampos P.},
        journal       = {arXiv preprint arXiv:2612.32677},
        year          = {2026},
        eprint        = {2612.32677},
        archivePrefix = {arXiv},
        primaryClass  = {cs.LG},
        url           = {https://arxiv.org/abs/2612.32677},
        abstract      = {Infrastructure management planning (IMP) poses significant challenges for multi-agent reinforcement learning (MARL) due to the complexity of system-level interactions among components, large-scale decision domains, and global signals in objectives and constraints. Existing MARL environments rarely capture all these aspects systematically at the scale necessary for real-world implementation. To address this gap, we introduce IMP-act, a suite of multi-agent environments that model the interaction between maintenance actions and traffic dynamics in multi-component transportation networks under global budget constraints. Implemented in JAX, our environments achieve up to 90x speedup in training time compared to their equivalent NumPy/PyTorch implementations, enabling efficient experimentation at scale. We leverage this computational efficiency to benchmark state-of-the-art MARL algorithms against expert-based heuristic baselines in environments with up to 178 agents. Our results show that MARL methods can outperform the heuristic baselines, especially when agents need to coordinate maintenance actions under finite budgets. However, as the environment size increases, MARL algorithms exhibit greater performance variability and sometimes converge to suboptimal policies. To further examine the limitations exhibited by MARL policies, we introduce a budget-aware action-selection strategy that prioritizes local maintenance actions when the cost of a proposed joint action exceeds the available global budget. This budget-aware policy generally results in higher expected returns compared to the evaluated MARL policies, underscoring remaining challenges and the need for methodological advances in multi-agent learning, particularly under global constraints and network-wide interdependencies. The IMP-act benchmark suite is publicly available at https://github.com/AI-for-Infrastructure-Management/imp-act.}
      }

  - pdf: https://doi.org/10.1016/j.ress.2026.113536
    code: https://github.com/prateekbhustali/price-of-decentralization
    venue_url: https://www.sciencedirect.com/journal/reliability-engineering-and-system-safety
    bibtex: |
      @article{bhustali2027price,
        title    = {The price of decentralization in managing engineering systems through multi-agent reinforcement learning},
        author   = {Bhustali, Prateek and Morato, Pablo G. and Papakonstantinou, Konstantinos G. and Andriotis, Charalampos P.},
        journal  = {Reliability Engineering \& System Safety},
        volume   = {279},
        pages    = {113536},
        year     = {2027},
        issn     = {0951-8320},
        doi      = {10.1016/j.ress.2026.113536},
        abstract = {Inspection and maintenance (I&M) planning involves sequential decision making under uncertainties and incomplete information, and can be modeled as a partially observable Markov decision process (POMDP). While single-agent deep reinforcement learning provides approximate solutions to POMDPs, it does not scale well in multi-component systems. Multi-agent deep reinforcement learning (MADRL) improves scalability by decentralizing decision-making across agents that locally control individual components. However, this decentralization can induce cooperation pathologies that degrade the optimality of the learned policies. To examine these effects in I&M planning, we introduce a set of deteriorating systems in which redundancy is varied systematically. These benchmark environments are designed such that computation of centralized (near-)optimal policies remains tractable, enabling us to quantify the price of decentralization. We implement and benchmark a broad set of MADRL algorithms spanning fully centralized and decentralized training paradigms, from value-factorization to actor–critic methods. Our results show a clear effect of redundancy on coordination: MADRL algorithms achieve near-optimal performance in series-like settings, whereas increasing redundancy amplifies coordination challenges and leads to optimality losses averaging 10.3% in the parallel configuration. Nonetheless, decentralized agents learn policies that consistently outperform optimized heuristic baselines. While both remain suboptimal relative to the centralized optimum, decentralized policies narrow the gap, highlighting the promise and current limitations of decentralized learning for maintenance planning.}
      }

  - pdf: https://research.tudelft.nl/files/232162271/978-3-031-74650-2.pdf
    code: https://github.com/prateekbhustali/optimality-of-decentralization
    venue: "Artificial Intelligence and Machine Learning. BNAIC/Benelearn 2023. Communications in Computer and Information Science, vol 2187. Springer, Cham"
    bibtex: |
      @inproceedings{bhustali2025assessing,
        title     = {Assessing the Optimality of Decentralized Inspection and Maintenance Policies for Stochastically Degrading Engineering Systems},
        author    = {Bhustali, Prateek and Andriotis, Charalampos P.},
        editor    = {Oliehoek, Frans A. and Kok, Manon and Verwer, Sicco},
        booktitle = {Artificial Intelligence and Machine Learning},
        pages     = {236--254},
        year      = {2025},
        publisher = {Springer Nature Switzerland},
        address   = {Cham},
        isbn      = {978-3-031-74650-5},
        doi       = {10.1007/978-3-031-74650-5_13},
        abstract  = {Long-term inspection and maintenance (I{\&}M) planning, a multi-stage stochastic optimization problem, can be efficiently formulated as a partially observable Markov decision process (POMDP). However, within this context, single-agent approaches do not scale well for large multi-component systems since the joint state, action and observation spaces grow exponentially with the number of components. To alleviate this curse of dimensionality, cooperative decentralized approaches, known as decentralized POMDPs, are often adopted and solved using multi-agent deep reinforcement learning (MADRL) algorithms. This paper examines the centralization vs. decentralization performance of MADRL formulations in I{\&}M planning of multi-component systems. Towards this, we set up a comprehensive computational experimental program focused on k-out-of-n system configurations, a common and broadly applicable archetype of deteriorating engineering systems, to highlight the manifestations of MADRL strengths and pathologies when optimizing global returns under varying decentralization relaxations.}
      }
---

<style>
/* Enlarge sidebar avatar (page-level override) */
#avatar { width: 192px !important; height: 192px !important; }
#avatar img { width: 100% !important; height: 100% !important; border-radius: 50% !important; object-fit: cover; }
</style>

{% include publications.html %}
