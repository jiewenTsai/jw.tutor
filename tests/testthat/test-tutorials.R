# jaba 的教學（inst/tutorials/jaba/，中文和英文各一份）：不跑，只檢查讀得懂、兩份的節和程式相同、
# 用到的函數在裝好的 jaba 裡。整份跑一次要幾分鐘，改了教學之後自己跑。

TUTORIALS <- c(zh = "response-times.zh-TW.qmd", en = "response-times.en.qmd")

# 一份教學：標題的層級、文字、程式（解析後的式子，沒有註解）
read_tutorial <- function(f) {
  lines <- readLines(system.file("tutorials", "jaba", f, package = "jw.tutor", mustWork = TRUE), encoding = "UTF-8")
  open <- grepl("^```\\{r", lines)
  fence <- grepl("^```", lines)
  in_code <- cumsum(fence) %% 2 == 1
  text <- lines[!in_code & !fence]
  headings <- grep("^#+ ", text, value = TRUE)
  list(text = text, levels = nchar(sub(" .*", "", headings)), n_chunks = sum(open), closed = sum(fence) %% 2 == 0,
       labels = sub("^```\\{r ([^,}]+).*", "\\1", lines[open]),
       code = as.list(parse(text = lines[in_code & !fence], keep.source = FALSE, encoding = "UTF-8")))
}

# 程式裡呼叫的函數。模型 jaba_model({...}) 裡的是模型語言，不算
called <- function(e) {
  if (!is.call(e)) {
    return(if (is.pairlist(e) || is.expression(e)) unlist(lapply(as.list(e), called)))
  }
  head <- e[[1]]
  if (is.call(head) && as.character(head[[1]]) %in% c("::", ":::")) {
    if (identical(as.character(head[[3]]), "jaba_model")) return("jaba.ir::jaba_model")
    return(c(paste(head[[2]], head[[3]], sep = "::"), unlist(lapply(as.list(e)[-1], called))))
  }
  # x[i, ] 的空引數沒有東西可看
  args <- Filter(\(a) !identical(a, quote(expr = )), as.list(e)[-1])
  c(if (is.name(head)) as.character(head) else called(head), unlist(lapply(args, called)))
}

test_that("jaba 的教學：兩份讀得懂，節和程式相同", {
  skip_if_not_installed("jaba", "0.11.0")
  both <- lapply(TUTORIALS, read_tutorial)
  for (n in names(both)) {
    expect_true(both[[n]]$closed, info = n)
    expect_gt(length(both[[n]]$code), 40)
    expect_match(both[[n]]$labels[1], "install")
  }
  expect_length(both$zh$levels, length(both$en$levels))
  expect_identical(both$zh$levels, both$en$levels)
  expect_identical(both$zh$labels, both$en$labels)
  expect_identical(both$zh$code[-1], both$en$code[-1])   # 第一句的錯誤訊息，兩份的語言不同
})

test_that("jaba 的教學：只用 jaba 匯出的函數", {
  skip_if_not_installed("jaba", "0.11.0")
  known <- c(getNamespaceExports("jaba"), unlist(lapply(c("base", "stats", "utils", "graphics"), getNamespaceExports)))
  for (n in names(TUTORIALS)) {
    x <- read_tutorial(TUTORIALS[[n]])
    calls <- unique(unlist(lapply(x$code, called)))
    own <- unlist(lapply(x$code, \(e) if (is.call(e) && identical(e[[1]], quote(`<-`)) && is.name(e[[2]])) as.character(e[[2]])))
    with_pkg <- strsplit(grep("::", calls, value = TRUE, fixed = TRUE), "::", fixed = TRUE)
    for (p in with_pkg) {
      skip_if_not_installed(p[1])
      expect_true(p[2] %in% getNamespaceExports(p[1]), info = paste(n, paste(p, collapse = "::")))
    }
    expect_identical(setdiff(grep("::", calls, value = TRUE, fixed = TRUE, invert = TRUE), c(known, own)), character(0), info = n)
    # 文字裡提到的函數，例如 `cond_gibbs()`
    said <- unique(unlist(regmatches(x$text, gregexpr("\\b(cond|rt)_[a-z_]+(?=\\()", x$text, perl = TRUE))))
    expect_gt(length(said), 5)
    expect_identical(setdiff(said, getNamespaceExports("jaba")), character(0), info = n)
  }
})
