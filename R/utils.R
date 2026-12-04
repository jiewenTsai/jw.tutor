# 小工具（和 kits 的同名內部函數相同，jw.tutor 不讀 kits 的內部）

# 條件成立時停下來（kits 的錯誤類別，和 kits_algorithm() 相同）
abort_if <- function(cond, ..., class = "kits_error_input") {
  if (cond) {
    stop(structure(class = c(class, "kits_error", "error", "condition"),
                   list(message = paste0(...), call = NULL)))
  }
}

# 數值印成小數點下 digits 位，不印 -0.00
fmt <- function(x, digits) {
  x <- round(x, digits)
  x[!is.na(x) & x == 0] <- 0
  sprintf("%.*f", as.integer(digits), x)
}

# 量尺的標籤：沒有記錄時寫 "(not recorded)"
scale_label <- function(s) {
  if (length(s) == 0 || all(is.na(s))) "(not recorded)" else paste(ifelse(is.na(s), "(not recorded)", s), collapse = ", ")
}
