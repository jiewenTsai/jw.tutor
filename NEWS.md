# jw.tutor (development version)

* New tutorial on responses and response times with the jaba package, moved here from jaba, in
  Traditional Chinese and in English (`inst/tutorials/jaba`, Quarto files). The two have the same
  sections and the same code. All data are simulated. jaba is in Suggests: `tutor()` and the teaching
  scripts of kits do not need it.

# jw.tutor 0.1.0

* First version: `tutor()` is `kits::kits_algorithm()` moved out of kits, with its topics (steps,
  formulas, components, references) and the eight teaching scripts (`inst/scripts`: cml, wle,
  link, norm_screen, norms, dif, drift, information) and their tests. It reads kits results through
  kits' exported accessors (`kits_scale()`, `kits_screen_rule()`, `kits_link_has_error()`, kits
  0.29.0), not its internals.
