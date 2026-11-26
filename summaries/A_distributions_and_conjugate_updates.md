# Appendix A. Distributions and Conjugate Updates

<!-- cite:begin -->
From *Bayesian Personalized Medicine: Utility, Value and Decision* by Alexandra Sokolova, Vadim Sokolov and Nicholas G. Polson (2026), appendix A. Cite as Sokolova, Sokolov and Polson (2026), *Bayesian Personalized Medicine: Utility, Value and Decision*, edition 1, https://doi.org/10.5281/zenodo.24564454. Book page: https://vsokolov.org/books/bayesian_personalized_medicine/. Source: https://github.com/VadimSokolov/bayesian_personalized_medicine.
<!-- cite:end -->

This appendix collects the conjugate prior and posterior updates used in the book and its companion volume. The models are the beta binomial for response rates, the normal with known variance for a treatment effect such as a log hazard ratio, the normal with unknown variance (normal inverse gamma), the gamma Poisson and exponential survival model for event rates, the Dirichlet multinomial for categorical outcomes, and the normal hierarchical model. For each it gives the prior, the likelihood and the posterior. It gives the predictive distribution for the beta binomial, known variance normal and gamma Poisson models, the marginal Student t posterior for the unknown variance normal, and the effective sample size of the prior, the number of observations the prior is worth, for every model except the hierarchical one; for the hierarchical model it gives the conditional posterior with its shrinkage factor and the marginal posterior of tau. A worked check updates a prior worth 25 events with a hazard ratio of 0.8 from 100 events. A final section gives the information time approximation: the variance of a log hazard ratio estimate is about 4 divided by the number of events with one to one allocation, and a Brownian motion in information time describes the path of the score statistic. The appendix states standard facts and proves nothing new.

## From the literature

- Conjugate families for exponential family likelihoods and their predictive distributions, as in standard Bayesian texts.
- Power prior discounting of historical data (Ibrahim and Chen 2000), as used in the beta binomial entry.
- The information time approximation for group sequential monitoring.

## New results

<!-- results:begin -->
No new results of this appendix are catalogued.
<!-- results:end -->

## Key terms

conjugate prior, beta binomial, normal normal, normal inverse gamma, gamma Poisson, exponential survival, Dirichlet multinomial, hierarchical normal model, effective sample size, predictive distribution, power prior, information time, log hazard ratio, Brownian motion
