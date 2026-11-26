# Chapter 9. Diagnosis and Test Accuracy

<!-- cite:begin -->
From *Bayesian Personalized Medicine: Utility, Value and Decision* by Alexandra Sokolova, Vadim Sokolov and Nicholas G. Polson (2026), chapter 9. Cite as Sokolova, Sokolov and Polson (2026), *Bayesian Personalized Medicine: Utility, Value and Decision*, edition 1, https://doi.org/10.5281/zenodo.24564454. Book page: https://vsokolov.org/books/bayesian_personalized_medicine/. Source: https://github.com/VadimSokolov/bayesian_personalized_medicine.
<!-- cite:end -->

How well does a diagnostic test separate diseased from healthy people, and how should that uncertainty enter the decision to test, treat or wait? The chapter treats sensitivity, specificity and prevalence as unknown quantities with Beta posteriors and propagates them to the positive and negative predictive values by Monte Carlo; the odds form shows why prevalence uncertainty dominates. It then connects the test to the treatment threshold of Pauker and Kassirer, computes the expected value of a test for one patient, and shows that for a single decision only the posterior means of sensitivity and specificity matter. The main part is Bayesian latent class analysis when no gold standard exists: two conditionally independent tests in one population leave five parameters and three degrees of freedom (non identifiability), which is resolved by the Hui and Walter two population design or by informative priors, fitted by Markov chain Monte Carlo (Gibbs sampling with latent counts in the original paper), and illustrated on the Strongyloides serology and stool examination survey. Conditional dependence between tests, a simulated two population check, Bayesian sample size for accuracy studies without a gold standard, and continuous markers with ROC curves and a utility based cutoff against the Youden index complete the chapter. The chapter states no new theorems.

## From the literature

- The latent class model for two tests without a gold standard and its non identifiability, with the two population solution (Hui and Walter 1980).
- Bayesian estimation of prevalence and test accuracy with informative Beta priors, and the Strongyloides data and priors (Joseph, Gyorkos and Coupal 1995).
- Bayesian models for conditional dependence between tests through covariances (Dendukuri and Joseph 2001).
- Bayesian sample size criteria for prevalence and test accuracy studies without a gold standard, including the limit on accuracy as the sample grows (Dendukuri, Rahme, Belisle and Joseph 2004).
- The threshold approach to treatment decisions (Pauker and Kassirer 1980).
- Bayes' theorem for predictive values, ROC curves and the Youden index.

## New results

<!-- results:begin -->
No new results of this chapter are catalogued.
<!-- results:end -->

## Key terms

diagnostic test, test accuracy, sensitivity, specificity, prevalence, positive predictive value, negative predictive value, likelihood ratio, Bayes' theorem, Beta prior, Monte Carlo, treatment threshold, test treat threshold, value of a test, latent class model, no gold standard, imperfect reference standard, non identifiability, Hui and Walter design, Gibbs sampling, conditional dependence, conditional independence, Strongyloides, serology, stool examination, sample size for accuracy studies, ROC curve, Youden index, utility based cutoff, continuous marker
