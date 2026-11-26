# Chapter 5. Causal Effects: Models, Accounting and Randomization

<!-- cite:begin -->
From *Bayesian Personalized Medicine: Utility, Value and Decision* by Alexandra Sokolova, Vadim Sokolov and Nicholas G. Polson (2026), chapter 5. Cite as Sokolova, Sokolov and Polson (2026), *Bayesian Personalized Medicine: Utility, Value and Decision*, edition 1, https://doi.org/10.5281/zenodo.24562216. Book page: https://vsokolov.org/books/bayesian_personalized_medicine/. Source: https://github.com/VadimSokolov/bayesian_personalized_medicine.
<!-- cite:end -->

This chapter argues for a model first view of causal inference: fit a probability model of the patient, report its posterior, and compute every causal effect as a functional of that posterior for a chosen covariate population. It uses McCullagh's coherence requirements for a statistical model, Kolmogorov consistency and extendibility, and de Finetti exchangeable models to show why sample dependent targets can fail. The average treatment effect is treated as an accounting identity over a population law, with potential outcomes, consistency, ignorability and strong ignorability. Noncollapsibility of the odds ratio and collapsibility of the risk difference under randomization illustrate that marginal summaries are accounting. The chapter compares finite population and superpopulation effects, Neyman's conservative variance, double machine learning, semiparametric efficiency and the Bernstein von Mises theorem, and answers objections from misspecification, counterfactual metaphysics and the ICH E9(R1) estimand framework. The Lanarkshire milk experiment and Student's critique motivate ignorable assignment, Rubin's theorem, pairing and twins, and randomization and the likelihood principle, and randomization inference against Bayesian inference.

## From the literature

What a statistical model is, with coherence across units and covariates (McCullagh 2002). Rubin's result that the posterior ignores an ignorable assignment mechanism (Rubin 1978), and the Bayesian bootstrap for an unknown covariate law (Rubin 1981). Potential outcomes, Neyman's randomization analysis and variance (Neyman 1923, translated 1990). Randomization tests and blocking (Fisher 1935; Cox 1958). Double machine learning (Chernozhukov and colleagues 2018). Semiparametric efficiency (Bickel and colleagues 1993; Hahn 1998) and a semiparametric Bernstein von Mises theorem (Ray and van der Vaart 2020). Noncollapsibility of the odds ratio (Gail, Wieand and Piantadosi 1984; Greenland, Robins and Pearl 1999), and why collapsibility cannot serve as a test for confounding (Pearl 2009). The Bayesian view of randomization (Kadane and Seidenfeld 1990). The Lanarkshire milk experiment (Leighton and McKinlay 1930), Student's critique (Student 1931) and his case for balanced field layouts (Student 1938).

## New results

The chapter has one catalogued result, that exchangeable de Finetti models meet McCullagh's coherence requirements. Rubin's theorem and the collapsibility proposition are results of others or standard, so they are not catalogued.

<!-- results:begin -->
- [Exchangeable de Finetti models satisfy the McCullagh coherence requirements](../RESULTS.md#exchangeable_models_are_coherent) (Proposition 5.1, page 45; proved): A model built from a de Finetti representation with one fixed prior is the marginal of the model for one more unit and is unchanged by relabelling, and it can predict at unseen covariate values once the outcome law is specified there. First stated in Polson and Sokolov (2026), Bayesian Causality: Models, Accounting and the Bayesian Alternative to Double Machine Learning, version 1.2.1, doi:10.5281/zenodo.23985916.
<!-- results:end -->

## Key terms

model first inference, estimand first, statistical model, McCullagh, coherence, extendibility, Kolmogorov consistency, de Finetti representation, exchangeability, potential outcomes, ignorability, strong ignorability, ignorable assignment, Rubin theorem, average treatment effect, accounting identity, noncollapsibility, collapsibility, odds ratio, risk difference, logistic regression, finite population effect, superpopulation effect, Neyman variance, double machine learning, DML, semiparametric efficiency, Bernstein von Mises, estimand framework, ICH E9(R1), randomization, likelihood principle, Lanarkshire milk experiment, Student, pairing, twins
