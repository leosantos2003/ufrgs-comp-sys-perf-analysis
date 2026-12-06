if (!requireNamespace("jsonlite", quietly = TRUE))
  stop("Falta jsonlite; restaure as dependências de renv.lock com renv::restore().")
lock <- jsonlite::fromJSON("renv.lock", simplifyVector = FALSE)
if (as.character(getRversion()) != lock$R$Version)
  stop(sprintf("R %s é necessário; encontrado %s.", lock$R$Version, getRversion()))
issues <- vapply(names(lock$Packages), function(p) {
  expected <- lock$Packages[[p]]$Version
  actual <- if (requireNamespace(p, quietly = TRUE)) as.character(packageVersion(p)) else "ausente"
  if (actual == "ausente" || package_version(actual) != package_version(expected)) sprintf("%s: esperado %s, encontrado %s", p, expected, actual) else ""
}, character(1))
issues <- issues[nzchar(issues)]
if (length(issues)) stop(paste("Dependências divergentes; execute renv::restore():", paste(issues, collapse = "; ")))
cat("R e pacotes conferem com renv.lock.\n")
