# Carrega a biblioteca do projeto após renv::restore(); a biblioteca do sistema
# também é aceita quando satisfaz integralmente as versões do lockfile.
root <- Sys.getenv("ETAPA3_ROOT")
if (nzchar(root) && dir.exists(file.path(root, "renv", "library"))) {
  if (!requireNamespace("renv", quietly = TRUE))
    stop("Instale renv 1.0.3 para carregar a biblioteca restaurada.")
  renv::load(project = root, quiet = TRUE)
}
