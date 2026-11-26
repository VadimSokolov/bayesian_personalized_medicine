# Chapter 6. Heterogeneity and Individualized Treatment Rules

<!-- cite:begin -->
From *Bayesian Personalized Medicine: Utility, Value and Decision* by Alexandra Sokolova, Vadim Sokolov and Nicholas G. Polson (2026), chapter 6. Cite as Sokolova, Sokolov and Polson (2026), *Bayesian Personalized Medicine: Utility, Value and Decision*, edition 1, https://doi.org/10.5281/zenodo.24564454. Book page: https://vsokolov.org/books/bayesian_personalized_medicine/. Source: https://github.com/VadimSokolov/bayesian_personalized_medicine.
<!-- cite:end -->

This chapter asks how a trial's average treatment effect becomes a decision for one patient. It defines the conditional average treatment effect and treats its estimation by hierarchical shrinkage of prespecified subgroups, Bayesian additive regression trees and Bayesian causal forests. It defines the Bayes optimal individualized treatment rule as the action whose posterior expected utility gain exceeds its costs and harms, and it treats dynamic treatment regimes by backward induction (Q learning) with sequential multiple assignment randomized trials. It then covers doubly robust estimation: the augmented inverse probability weighted estimator, the efficient influence function, targeted maximum likelihood estimation and its collaborative version, with a simulation that compares the estimators under misspecified outcome and propensity models, and a discussion of how a Bayesian should read them. Further sections cover longitudinal regimes and sequential double robustness, incremental propensity score interventions and modified treatment policies, learned rules and the value of the optimal rule, the DR learner, mediation, biomarker enrichment and stratification with the TAILORx and MINDACT breast cancer trials, and N of 1 and micro randomized trials. The chapter states no theorems.

## From the literature

The Bayesian additive regression trees model (Chipman, George and McCulloch 2010). Bayesian causal forests (Hahn, Murray and Carvalho 2020). Q learning and optimal dynamic treatment regimes (Murphy 2003; Chakraborty and Moodie 2013). Sequential multiple assignment randomized trials (Murphy 2005). The augmented inverse probability weighted estimator (Robins, Rotnitzky and Zhao 1994; Bang and Robins 2005). Targeted maximum likelihood estimation (van der Laan and Rubin 2006) and collaborative TMLE (van der Laan and Gruber 2010). Sequentially doubly robust estimation of regime values (Luedtke, Sofrygin, van der Laan and Carone 2017). Incremental propensity score interventions (Kennedy 2019). Modified treatment policies (Haneuse and Rotnitzky 2013; Diaz and coauthors 2023). Inference for the value of an optimal rule (Luedtke and van der Laan 2016). The DR learner (Kennedy 2023). The R learner (Nie and Wager 2021) and the EP learner (van der Laan, Carone and Luedtke 2024). The natural direct effect (Robins and Greenland 1992). Micro randomized trials (Klasnja and coauthors 2015). The TAILORx trial (Sparano and coauthors 2018) and the MINDACT trial (Cardoso and coauthors 2016).

## New results

The chapter has no labeled theorem, proposition or lemma. The simulation of doubly robust estimators and the shrinkage example are computations reported in the text.

<!-- results:begin -->
No new results of this chapter are catalogued.
<!-- results:end -->

## Key terms

heterogeneity of treatment effects, conditional average treatment effect, CATE, subgroup analysis, shrinkage, hierarchical model, horseshoe prior, BART, Bayesian additive regression trees, Bayesian causal forests, individualized treatment rule, optimal treatment rule, precision medicine, dynamic treatment regime, Q learning, backward induction, SMART, sequential multiple assignment randomized trial, doubly robust, AIPW, augmented inverse probability weighting, propensity score, efficient influence function, TMLE, targeted maximum likelihood, CTMLE, positivity, incremental propensity score intervention, modified treatment policy, DR learner, T learner, mediation, natural direct effect, enrichment, biomarker, TAILORx, MINDACT, N of 1 trial, micro randomized trial
