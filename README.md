# jw.tutor

The algorithms behind the results of [kits](https://github.com/jiewenTsai/kits). `tutor()` reads a
kits result (or a topic) and says which algorithm made it: the steps, one formula per step, the
`kits_` and `algo_` functions that run them, key references, and the teaching script in
`inst/scripts` that reproduces the numbers without kits.

```r
library(kits)
library(jw.tutor)

betas <- list(a1 = c(-1, 0), a2 = 0.5, a3 = -0.5)
item <- kits_item(kits_sim(rnorm(200), betas, seed = 1), scale = "demo")
tutor(item)        # the CML calibration behind this result
tutor("link")      # a topic: cml, wle, link, norms, norm_screen, dif, drift, information
```

`tutor()` was `kits::kits_algorithm()` up to kits 0.29.0: kits keeps the computation, jw.tutor the
teaching.

## Tutorials for jaba

One tutorial in two languages: responses and response times with the jaba package, from the data to
the report. The sections and the code are the same, and all data are simulated.

| Language | File |
|---|---|
| Traditional Chinese | [response-times.zh-TW.qmd](inst/tutorials/jaba/response-times.zh-TW.qmd) |
| English | [response-times.en.qmd](inst/tutorials/jaba/response-times.en.qmd) |

They are Quarto files, not built vignettes. Copy one to your own folder and open it:

```r
file <- system.file("tutorials", "jaba", "response-times.en.qmd", package = "jw.tutor")
file.copy(file, ".")
file.edit("response-times.en.qmd")                 # run the chunks one by one
quarto::quarto_render("response-times.en.qmd")     # or make the HTML page (needs Quarto)
```

You can read the files without jaba. To run them you need jaba 0.10.0 or later, from GitHub
(`remotes::install_github("jiewenTsai/jaba")`). The first chunk says what to install, and stops when
jaba is missing. The tutorials do not use kits, but the package jw.tutor imports it. Without kits,
take the files from the links above.
