# Chapter 8. Worked Personalized Decisions

<!-- cite:begin -->
From *Bayesian Personalized Medicine: Utility, Value and Decision* by Alexandra Sokolova, Vadim Sokolov and Nicholas G. Polson (2026), chapter 8. Cite as Sokolova, Sokolov and Polson (2026), *Bayesian Personalized Medicine: Utility, Value and Decision*, edition 1, https://doi.org/10.5281/zenodo.24564454. Book page: https://vsokolov.org/books/bayesian_personalized_medicine/. Source: https://github.com/VadimSokolov/bayesian_personalized_medicine.
<!-- cite:end -->

This chapter works three stylized personalized decisions to show how a trial posterior becomes a choice for one patient. In case one a preventive drug with a posterior mean relative risk of 0.751 is evaluated at several baseline risks: expected absolute risk reduction, number needed to treat, net benefit and the risk threshold at which treatment pays, with statin guideline cut points translated into the harm at which treatment pays, and the point that uncertainty about baseline risk matters more than uncertainty about the relative risk. In case two a clinician chooses between withholding treatment, testing and treating empirically, using the treatment, testing and test treatment thresholds computed from sensitivity, specificity, benefit and harm, with a sensitivity analysis in the harm of treatment. In case three a biomarker modifies the treatment effect on a log odds scale, and the posterior of the effect and the posterior probability of benefit are tabulated across biomarker values. The chapter ends with three lessons: translate relative effects into absolute ones, write the thresholds down, and respect the larger posterior uncertainty for patients unlike those enrolled. It states no theorems; all numbers are closed form or short R computations.

## From the literature

The treatment threshold and the testing thresholds in the test or treat decision (Pauker and Kassirer 1980). The net benefit and risk threshold calculation for preventive treatment is standard decision analysis, as in the statin guidelines (Stone and coauthors 2014; US Preventive Services Task Force 2022; NICE 2014, 2023), and the timing framework follows Parmigiani (1997).

## New results

The chapter has no labeled theorem, proposition or lemma. The thresholds and tables are computations reported in the text.

<!-- results:begin -->
No new results of this chapter are catalogued.
<!-- results:end -->

## Key terms

personalized decision, absolute risk reduction, number needed to treat, relative risk, net benefit, risk threshold, statin, treatment threshold, testing threshold, test or treat, sensitivity, specificity, diagnostic test, decision analysis, shared decision making, biomarker, effect modification, posterior probability of benefit, utility, harm of treatment
