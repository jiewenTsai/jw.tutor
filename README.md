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
