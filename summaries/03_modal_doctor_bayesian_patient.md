# Chapter 3. Modal Doctor, Bayesian Patient

<!-- cite:begin -->
From *Bayesian Personalized Medicine: Utility, Value and Decision* by Alexandra Sokolova, Vadim Sokolov and Nicholas G. Polson (2026), chapter 3. Cite as Sokolova, Sokolov and Polson (2026), *Bayesian Personalized Medicine: Utility, Value and Decision*, edition 1, https://doi.org/10.5281/zenodo.24564454. Book page: https://vsokolov.org/books/bayesian_personalized_medicine/. Source: https://github.com/VadimSokolov/bayesian_personalized_medicine.
<!-- cite:end -->

This chapter asks why a physician who prescribes from the most likely disease state and a patient who weighs the whole posterior can reach different treatment decisions. It develops the question through two prostate cancer cases, Patient A and Andy Grove, and a Bayesian decision model with Partin table disease states, hierarchical Beta priors calibrated to the published nomogram accuracy for the two common states and anchored to an illustrative clinical threshold for the two rare ones, and a phase decomposed QALY utility with discounting. It compares the MAP rule (act on the modal state) with the Bayes rule (maximize posterior expected utility), and proves that some Bayes action is at least as aggressive as the MAP action when the advantage of aggressive treatment grows with severity and the posterior puts no mass below its mode, gives a lower bound on the expected advantage of the aggressive action in terms of tail mass and cost ratio, and shows that, at equal direct utility, a posterior yielding action such as prostatectomy with nodal dissection has at least the sequential value of a posterior absorbing one, so that direct utility undervalues it. Computations, of direct utility only, cover discount rate sensitivity, certainty equivalents, active surveillance, radical prostatectomy, radiation, and the Grove counterfactual.

## From the literature

- Bayesian decision theory (Berger 1985; Robert 2007; Parmigiani and Inoue 2009), the prior as a quantity to be elicited (Berry 1996), and Bayesian clinical trial design (Berry 1985; Berry, Carlin, Lee and Müller 2010).
- The Partin tables for pathological stage of prostate cancer (Partin et al. 1997; updated by Eifler et al. 2013) and Andy Grove's account of his own treatment decision (Grove 1996).
- Expected value of perfect information in health decisions (Felli and Hazen 1998; Claxton 1999).
- Empirical Bayes estimation (Efron 2014) and robust Bayesian analysis (Berger 1994).
- Active surveillance for low risk prostate cancer (Klotz 2017) and the guideline recommendations (Schaeffer et al. 2024 for the NCCN; Cornford, Tilki et al. 2025 for the EAU).

## New results

<!-- results:begin -->
- [Severity monotone divergence of the Bayes and MAP actions](../RESULTS.md#severity_monotone_divergence) (Proposition 3.1, page 26; proved): When the advantage of aggressive treatment grows with severity and the posterior has no mass below its mode, some Bayes action is at least as aggressive as the action chosen at the modal state. New in this book.
- [Wedge lower bound for the Bayes advantage of aggressive treatment](../RESULTS.md#wedge_lower_bound) (Proposition 3.2, page 26; proved): A closed form bound in the posterior tail mass and the cost ratio gives a sufficient condition under which the Bayes rule prefers the aggressive action even when the modal rule prefers the conservative one. New in this book.
- [Undervaluation of posterior yielding actions by direct utility](../RESULTS.md#undervaluation_of_posterior_yielding_actions) (Proposition 3.3, page 28; proved): An action that leaves an informative posterior has a sequential value at least as large as an action that preserves the prior and removes later options, even when their direct utilities are equal, and the gap is zero only if one later action is optimal under every posterior the first action can leave. New in this book.
<!-- results:end -->

## Key terms

Modal Doctor, MAP rule, Bayes rule, posterior expected utility, wedge, prostate cancer, Partin tables, Gleason score, active surveillance, radical prostatectomy, nodal dissection, radiation therapy, Patient A, Andy Grove, nomogram calibration, hierarchical Beta prior, certainty equivalent, ambiguity aversion, aversion to uncertainty about probabilities, QALY, discount rate, information yield, posterior yielding action, option value, expected value of perfect information, EVPI, increasing differences, tail mass, personalized medicine
