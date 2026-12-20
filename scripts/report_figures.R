# Figuras vetoriais do artigo a partir das observações validadas.
suppressPackageStartupMessages({library(readr); library(dplyr); library(ggplot2)})
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1) stop("Informe o diretório de saída")
x <- read_csv("data/processed/measurements.csv", col_types = cols(.default = col_character(), N = col_integer(), L = col_integer(), G = col_integer(), batch = col_integer(), replication = col_integer(), wall_time_ns = col_double()), show_col_types = FALSE) |>
  filter(measurement_mode == "baseline") |>
  mutate(ms = wall_time_ns / (batch * G * 1e6))
stopifnot(nrow(x) == 90, !anyDuplicated(x[c("N", "L", "seed")]), all(x$ms > 0), all(count(x, N, L)$n == 10))
p <- ggplot(x, aes(factor(N), ms)) +
  geom_point(position = position_jitter(width = .08, height = 0, seed = 20261206), alpha = .7, colour = "#0072B2", size = 1.5) +
  facet_wrap(~L, labeller = label_both) + scale_y_log10() +
  labs(x = "População N", y = "Tempo por geração (ms, escala log10)") +
  theme_bw(base_size = 10) + theme(panel.grid.minor = element_blank())
ggsave(file.path(args[1], "tempo.pdf"), p, width = 6.3, height = 3.1, device = cairo_pdf)
contrasts <- list()
for (factor in c("N", "L")) {
  fixed <- if (factor == "N") "L" else "N"
  levels <- if (factor == "N") c(128, 512, 2048) else c(64, 256, 1024)
  fixed_levels <- if (factor == "N") c(64, 256, 1024) else c(128, 512, 2048)
  for (v in fixed_levels) for (i in 1:2) {
    lo <- x |> filter(.data[[fixed]] == v, .data[[factor]] == levels[i]) |> select(seed, lo = ms)
    hi <- x |> filter(.data[[fixed]] == v, .data[[factor]] == levels[i+1]) |> select(seed, hi = ms)
    pair <- inner_join(lo, hi, by = "seed", relationship = "one-to-one")
    stopifnot(nrow(pair) == 10)
    test <- t.test(log(pair$hi) - log(pair$lo))
    contrasts[[length(contrasts) + 1]] <- data.frame(fator = factor, fixo = v, baixo = levels[i], alto = levels[i+1], label = paste0(factor, ": ", levels[i], "–", levels[i+1], "; ", fixed, "=", v), ratio = exp(unname(test$estimate)), low = exp(test$conf.int[1]), high = exp(test$conf.int[2]), correlacao = cor(log(pair$lo), log(pair$hi)))
  }
}
c <- bind_rows(contrasts)
stopifnot(nrow(c) == 12, all(c$low > 1))
p <- ggplot(c, aes(ratio, reorder(label, ratio))) + geom_vline(xintercept = 4, linetype = "dashed", colour = "grey40") +
  geom_errorbar(aes(xmin = low, xmax = high), orientation = "y", width = .18, colour = "#0072B2") + geom_point(colour = "#0072B2", size = 1.6) +
  facet_grid(fator ~ ., scales = "free_y", space = "free_y") +
  labs(x = "Razão de médias geométricas do tempo (maior / menor)", y = NULL) +
  theme_bw(base_size = 9) + theme(panel.grid.minor = element_blank())
ggsave(file.path(args[1], "contrastes.pdf"), p, width = 6.3, height = 4.2, device = cairo_pdf)

# Gráficos adicionais seguem as mesmas definições do caderno da Etapa 3.
library(tidyr)
library(grid)
all_data <- read_csv("data/processed/measurements.csv", col_types = cols(
  .default = col_character(), N = col_integer(), L = col_integer(), G = col_integer(),
  batch = col_integer(), replication = col_integer(), order = col_integer(),
  wall_time_ns = col_double(), phase_eval_ns = col_double(), phase_selection_ns = col_double(),
  phase_crossover_ns = col_double(), phase_mutation_ns = col_double(), phase_replacement_ns = col_double(),
  cycles = col_double(), instructions = col_double(), cache_references = col_double(), cache_misses = col_double()), show_col_types = FALSE)
base <- all_data |> filter(measurement_mode == "baseline") |>
  mutate(ms = wall_time_ns / (batch * G * 1e6), vazao = batch * N * L * G / wall_time_ns * 1000)
stopifnot(nrow(base) == 90)
p <- ggplot(base, aes(factor(N), vazao)) +
  geom_point(position = position_jitter(width = .09, height = 0, seed = 20261206), colour = "#0072B2", alpha = .7, size = 1.5) +
  facet_wrap(~L, labeller = label_both) +
  labs(x = "População N", y = "Vazão (milhões de genes/s)") +
  theme_bw(base_size = 10) + theme(panel.grid.minor = element_blank())
ggsave(file.path(args[1], "vazao.pdf"), p, width = 6.3, height = 3.1, device = cairo_pdf)

# Custo nominal: tempo por geração dividido por N*L; não é contagem de acessos.
base <- base |> mutate(custo_ns = wall_time_ns / (batch * G * N * L))
p <- ggplot(base, aes(factor(L), custo_ns)) +
  geom_point(position = position_jitter(width = .08, height = 0, seed = 20261206), colour = "#0072B2", alpha = .7, size = 1.5) +
  facet_wrap(~N, labeller = label_both) +
  labs(x = "Comprimento L", y = "Tempo por gene nominal (ns)") +
  theme_bw(base_size = 10) + theme(panel.grid.minor = element_blank())
ggsave(file.path(args[1], "custo-normalizado.pdf"), p, width = 6.3, height = 3.1, device = cairo_pdf)

interaction <- base |> group_by(N, L) |> summarise(ms = mean(ms), .groups = "drop")
p <- ggplot(interaction, aes(factor(N), ms, colour = factor(L), group = L)) +
  geom_point(size = 2) + geom_line() + scale_y_log10() +
  scale_colour_manual(values = c("#0072B2", "#D55E00", "#009E73"), name = "Comprimento L") +
  labs(x = "População N", y = "Tempo médio por geração (ms, escala log10)") +
  theme_bw(base_size = 10) + theme(legend.position = "bottom", panel.grid.minor = element_blank())
ggsave(file.path(args[1], "interacao.pdf"), p, width = 6.3, height = 3.2, device = cairo_pdf)

ph <- all_data |> filter(measurement_mode == "phases")
keys <- c("N", "L", "G", "batch", "replication", "seed")
stopifnot(nrow(ph) == 45, !anyDuplicated(ph[keys]), !anyDuplicated(base[keys]))
paired <- ph |> left_join(select(base, all_of(keys), baseline_ns = wall_time_ns), by = keys, relationship = "one-to-one") |>
  mutate(overhead = 100 * (wall_time_ns - baseline_ns) / baseline_ns,
         restante = wall_time_ns - phase_eval_ns - phase_selection_ns - phase_crossover_ns - phase_mutation_ns - phase_replacement_ns)
stopifnot(all(!is.na(paired$baseline_ns)), all(paired$restante >= 0))
composition <- paired |> pivot_longer(c(phase_eval_ns, phase_selection_ns, phase_crossover_ns, phase_mutation_ns, phase_replacement_ns, restante), names_to = "fase", values_to = "tempo") |>
  mutate(percent = 100 * tempo / wall_time_ns,
         fase = recode(fase, phase_eval_ns = "Avaliação", phase_selection_ns = "Seleção", phase_crossover_ns = "Cruzamento", phase_mutation_ns = "Mutação", phase_replacement_ns = "Substituição", restante = "Fora das fases")) |>
  group_by(N, L, fase) |> summarise(percent = mean(percent), .groups = "drop")
p <- ggplot(composition, aes(factor(N), percent, fill = fase)) + geom_col() + facet_wrap(~L, labeller = label_both) +
  scale_fill_manual(values = c("#0072B2", "#CC79A7", "#999999", "#009E73", "#E69F00", "#D55E00"), name = "Fase") +
  labs(x = "População N", y = "Tempo instrumentado médio (%)") +
  theme_bw(base_size = 10) + theme(legend.position = "bottom", legend.text = element_text(size = 8)) + guides(fill = guide_legend(nrow = 2))
ggsave(file.path(args[1], "fases.pdf"), p, width = 6.3, height = 3.7, device = cairo_pdf)
p <- ggplot(paired, aes(factor(N), overhead)) + geom_hline(yintercept = 0, linetype = "dashed") +
  geom_point(position = position_jitter(width = .09, height = 0, seed = 20261206), colour = "#0072B2", size = 1.6) +
  facet_wrap(~L, labeller = label_both) + labs(x = "População N", y = "Diferença relativa ao baseline (%)") + theme_bw(base_size = 10)
ggsave(file.path(args[1], "overhead.pdf"), p, width = 6.3, height = 3.1, device = cairo_pdf)

perf <- all_data |> filter(measurement_mode == "perf") |>
  mutate(valor = if_else(perf_group == "ipc_user", instructions / cycles, 100 * cache_misses / cache_references),
         metrica = if_else(perf_group == "ipc_user", "IPC (instruções/ciclo)", "Faltas / referências (%)"))
stopifnot(nrow(perf) == 90, all(perf$perf_multiplexed == "no"), all(is.finite(perf$valor)), all(count(perf, N, L, metrica)$n == 5))
perf_ci <- perf |> group_by(N, L, metrica) |> summarise(n = n(), media = mean(valor), se = sd(valor) / sqrt(n()),
  baixo = media - qt(.975, n() - 1) * se, alto = media + qt(.975, n() - 1) * se, .groups = "drop")
p <- ggplot(perf_ci, aes(factor(N), media)) + geom_errorbar(aes(ymin = baixo, ymax = alto), width = .15) +
  geom_point(colour = "#0072B2", size = 1.6) + facet_grid(metrica ~ L, scales = "free_y", labeller = label_both) +
  labs(x = "População N", y = "Média da razão por execução") + theme_bw(base_size = 9)
ggsave(file.path(args[1], "perf.pdf"), p, width = 6.3, height = 4.0, device = cairo_pdf)

model <- lm(log(ms) ~ factor(N) * factor(L) + factor(replication), data = base)
stopifnot(df.residual(model) == 72)
diagnostic <- base |> mutate(residuo = resid(model), cook = cooks.distance(model)) |> arrange(order)
p1 <- ggplot(diagnostic, aes(order, residuo)) + geom_hline(yintercept = 0, linetype = "dashed") +
  geom_point(colour = "#0072B2", size = 1.1) + labs(x = "Ordem global planejada", y = "Resíduo (log de tempo)") + theme_bw(base_size = 9)
p2 <- ggplot(diagnostic, aes(seq_along(cook), cook)) + geom_hline(yintercept = 4 / nrow(diagnostic), linetype = "dashed") +
  geom_point(colour = "#0072B2", size = 1.1) + labs(x = "Ordem entre observações baseline", y = "Distância de Cook") + theme_bw(base_size = 9)
cairo_pdf(file.path(args[1], "diagnosticos.pdf"), width = 6.3, height = 5.3)
grid.newpage(); pushViewport(viewport(layout = grid.layout(2, 1)))
print(p1, vp = viewport(layout.pos.row = 1, layout.pos.col = 1))
print(p2, vp = viewport(layout.pos.row = 2, layout.pos.col = 1))
dev.off()

# O Q-Q torna visível a evidência das caudas discutida no artigo.
model_loglog <- lm(log(ms) ~ log(N) * log(L) + factor(replication), data = base)
stopifnot(nobs(model_loglog) == 90)
qq_data <- bind_rows(
  data.frame(modelo = "Por combinação", residuo = rstandard(model)),
  data.frame(modelo = "Log-log com interação", residuo = rstandard(model_loglog)))
p <- ggplot(qq_data, aes(sample = residuo)) + stat_qq(colour = "#0072B2", size = 1.2) +
  stat_qq_line(linetype = "dashed") + facet_wrap(~modelo) +
  labs(x = "Quantil de uma distribuição normal", y = "Resíduo padronizado observado") +
  theme_bw(base_size = 10) + theme(panel.grid.minor = element_blank())
ggsave(file.path(args[1], "qq-modelos.pdf"), p, width = 6.3, height = 3.4, device = cairo_pdf)

# O relatório usa os mesmos dados, estimandos e modelos do caderno, sem
# transcrever manualmente seus resultados numéricos. Mudanças que invalidem as
# afirmações qualitativas interrompem a compilação para revisão humana.
stopifnot(all(all_data$G == 100L), all(as.numeric(all_data$p_c) == .9),
          all(as.numeric(all_data$p_m) == .01), all(as.integer(all_data$core_id) == 0L),
          setequal(unique(all_data$source_campaign), c("baseline-2026-11-07T17_08_32-03_00",
            "phases-2026-11-08T00_39_18-03_00", "perf-2026-11-08T01_45_16-03_00")))
summary_base <- base |> group_by(N, L) |> summarise(
  mediana_ns = median(wall_time_ns / (batch * G)),
  mediana_vazao = median(vazao), mediana_custo_ns = median(wall_time_ns / (batch * G * N * L)),
  .groups = "drop")
ref_base <- read_csv("data/processed/baseline-treatment-summary.csv", show_col_types = FALSE)
check <- inner_join(summary_base, ref_base, by = c("N", "L"), relationship = "one-to-one")
stopifnot(nrow(check) == 9, all(abs(check$mediana_ns / check$time_per_generation_median_ns - 1) < 1e-10),
          all(abs(check$mediana_vazao / check$throughput_median_mgenes_s - 1) < 1e-10),
          all(abs(check$mediana_custo_ns / (check$mediana_ns / (check$N * check$L)) - 1) < 1e-10))
ordered_cost <- summary_base |> arrange(N, L) |> group_by(N) |> summarise(cai = all(diff(mediana_custo_ns) < 0), .groups = "drop")
stopifnot(all(ordered_cost$cai))
stopifnot(all(c$low > 1), sum(c$fator == "N" & c$low <= 4 & c$high >= 4) == 5,
          all(c$high[c$fator == "L" & c$baixo == 64] < 4),
          c$low[c$fator == "L" & c$fixo == 512 & c$baixo == 256] <= 4,
          c$high[c$fator == "L" & c$fixo == 512 & c$baixo == 256] >= 4,
          sum(c$correlacao < 0) == 6)
phase_mut <- composition |> filter(fase == "Mutação")
phase_sel <- composition |> filter(fase == "Seleção")
stopifnot(nrow(phase_mut) == 9, all(phase_mut$percent > 50))
overhead_summary <- paired |> group_by(N, L) |> summarise(mediana = median(overhead), .groups = "drop")
model_add <- lm(log(ms) ~ log(N) + log(L) + factor(replication), data = base)
models <- list("Por combinação" = model, "Log-log sem interação" = model_add, "Log-log com interação" = model_loglog)
model_comparison <- data.frame(modelo = names(models), parametros = sapply(models, function(m) length(coef(m))),
  aic = sapply(models, AIC), r2 = sapply(models, function(m) summary(m)$adj.r.squared),
  gl = sapply(models, df.residual))
comparison <- anova(model_add, model_loglog)
p_interaction <- comparison$`Pr(>F)`[2]
ci_model <- confint(model)
interactions <- ci_model[grepl(":", rownames(ci_model)), , drop = FALSE]
stopifnot(nrow(interactions) == 4, all(interactions[,1] < 0 & interactions[,2] > 0),
          AIC(model) < AIC(model_add), AIC(model) < AIC(model_loglog),
          p_interaction > .05, sum(diagnostic$cook > 4 / nrow(diagnostic)) == 5)
elasticity <- function(factor, other) {
  contrast <- setNames(rep(0, length(coef(model_loglog))), names(coef(model_loglog)))
  contrast[if (factor == "N") "log(N)" else "log(L)"] <- 1
  contrast["log(N):log(L)"] <- log(other)
  estimate <- sum(contrast * coef(model_loglog))
  error <- sqrt(drop(t(contrast) %*% vcov(model_loglog) %*% contrast))
  margin <- qt(.975, df.residual(model_loglog)) * error
  data.frame(fator = factor, outro = other, estimativa = estimate, baixo = estimate - margin, alto = estimate + margin)
}
elasticities <- bind_rows(lapply(c(64,256,1024), function(v) elasticity("N", v)),
                          lapply(c(128,512,2048), function(v) elasticity("L", v)))
# Contrastes exemplares e influência, com cálculos independentes do conteúdo textual.
lo <- base |> filter(N == 512, L == 64) |> select(seed, lo = ms)
hi <- base |> filter(N == 2048, L == 64) |> select(seed, hi = ms)
pairs <- inner_join(lo, hi, by = "seed", relationship = "one-to-one")
paired_ic <- exp(t.test(log(pairs$hi) - log(pairs$lo))$conf.int)
welch_ic <- exp(t.test(log(pairs$hi), log(pairs$lo), paired = FALSE)$conf.int)
max_cook <- which.max(cooks.distance(model))
without_max <- lm(log(ms) ~ factor(N) * factor(L) + factor(replication), data = base[-max_cook, ])
max_shift <- max(abs(coef(model) - coef(without_max)))
fmt <- function(x, digits) formatC(x, format = "f", digits = digits, decimal.mark = ",")
get_cell <- function(n, l, col) summary_base |> filter(N == n, L == l) |> pull(all_of(col))
macros <- list(
  PopMin = fmt(min(c$ratio[c$fator == "N"]), 2), PopMax = fmt(max(c$ratio[c$fator == "N"]), 2),
  LenMin = fmt(min(c$ratio[c$fator == "L"]), 2), LenMax = fmt(max(c$ratio[c$fator == "L"]), 2),
  TempoMin = fmt(get_cell(128,64,"mediana_ns") / 1e6, 3), TempoMax = fmt(get_cell(2048,1024,"mediana_ns") / 1e6, 2),
  TempoMedioEx = fmt(get_cell(512,64,"mediana_ns") / 1e6, 3), TempoLongoEx = fmt(get_cell(128,256,"mediana_ns") / 1e6, 3),
  RazaoMedianaEx = fmt(get_cell(128,256,"mediana_ns") / get_cell(128,64,"mediana_ns"), 2),
  VazaoPequena = fmt(get_cell(512,64,"mediana_vazao"), 0), VazaoMedia = fmt(get_cell(512,256,"mediana_vazao"), 0),
  VazaoGrande = fmt(get_cell(512,1024,"mediana_vazao"), 0),
  CustoPequeno = fmt(get_cell(512,64,"mediana_custo_ns"), 2), CustoMedio = fmt(get_cell(512,256,"mediana_custo_ns"), 2),
  CustoGrande = fmt(get_cell(512,1024,"mediana_custo_ns"), 2),
  CustoReducao = fmt(100 * (1 - get_cell(512,1024,"mediana_custo_ns") / get_cell(512,64,"mediana_custo_ns")), 1),
  CustoRazaoPrimeiro = fmt(c$ratio[c$fator == "L" & c$fixo == 512 & c$baixo == 64] / 4, 3),
  CustoPrimeiroBaixo = fmt(c$low[c$fator == "L" & c$fixo == 512 & c$baixo == 64] / 4, 3),
  CustoPrimeiroAlto = fmt(c$high[c$fator == "L" & c$fixo == 512 & c$baixo == 64] / 4, 3),
  CustoRazaoSegundo = fmt(c$ratio[c$fator == "L" & c$fixo == 512 & c$baixo == 256] / 4, 3),
  CustoSegundoBaixo = fmt(c$low[c$fator == "L" & c$fixo == 512 & c$baixo == 256] / 4, 3),
  CustoSegundoAlto = fmt(c$high[c$fator == "L" & c$fixo == 512 & c$baixo == 256] / 4, 3),
  MutacaoMin = fmt(min(phase_mut$percent), 1), MutacaoMax = fmt(max(phase_mut$percent), 1),
  MutacaoLcurto = fmt(min(phase_mut$percent[phase_mut$L == 64]), 1),
  MutacaoLlongoMin = fmt(min(phase_mut$percent[phase_mut$L == 1024]), 1), MutacaoLlongoMax = fmt(max(phase_mut$percent[phase_mut$L == 1024]), 1),
  SelecaoCurto = fmt(mean(phase_sel$percent[phase_sel$L == 64]), 1), SelecaoLongo = fmt(mean(phase_sel$percent[phase_sel$L == 1024]), 2),
  DiferencaMin = fmt(min(overhead_summary$mediana), 2), DiferencaMax = fmt(max(overhead_summary$mediana), 2),
  IpcMin = fmt(min(perf_ci$media[perf_ci$metrica == "IPC (instruções/ciclo)"]), 2),
  IpcMax = fmt(max(perf_ci$media[perf_ci$metrica == "IPC (instruções/ciclo)"]), 2),
  CacheMin = fmt(min(perf_ci$media[perf_ci$metrica == "Faltas / referências (%)"]), 1),
  CacheMax = fmt(max(perf_ci$media[perf_ci$metrica == "Faltas / referências (%)"]), 1),
  CacheExCurto = fmt(perf_ci$media[perf_ci$N == 512 & perf_ci$L == 64 & perf_ci$metrica == "Faltas / referências (%)"], 1),
  CacheExLongo = fmt(perf_ci$media[perf_ci$N == 512 & perf_ci$L == 1024 & perf_ci$metrica == "Faltas / referências (%)"], 1),
  CacheExCurtoBaixo = fmt(perf_ci$baixo[perf_ci$N == 512 & perf_ci$L == 64 & perf_ci$metrica == "Faltas / referências (%)"], 1),
  CacheExCurtoAlto = fmt(perf_ci$alto[perf_ci$N == 512 & perf_ci$L == 64 & perf_ci$metrica == "Faltas / referências (%)"], 1),
  CacheExLongoBaixo = fmt(perf_ci$baixo[perf_ci$N == 512 & perf_ci$L == 1024 & perf_ci$metrica == "Faltas / referências (%)"], 1),
  CacheExLongoAlto = fmt(perf_ci$alto[perf_ci$N == 512 & perf_ci$L == 1024 & perf_ci$metrica == "Faltas / referências (%)"], 1),
  PInteracao = fmt(p_interaction, 2), CookNumero = as.character(sum(diagnostic$cook > 4 / nrow(diagnostic))),
  CorNumero = as.character(sum(c$correlacao < 0)), MudancaCook = fmt(max_shift, 3),
  ParBaixo = fmt(paired_ic[1], 3), ParAlto = fmt(paired_ic[2], 3), WelchBaixo = fmt(welch_ic[1], 3), WelchAlto = fmt(welch_ic[2], 3))
writeLines(vapply(names(macros), function(n) paste0("\\newcommand{\\", n, "}{", macros[[n]], "}"), character(1)), file.path(args[1], "resultados-gerados.tex"))
tex_br <- intToUtf8(c(92, 92))
model_lines <- c("\\begin{tabular}{lrrrr}\\toprule", paste0("Modelo & Par. & AIC & $R^2$ ajust. & GL ", tex_br, "\\midrule"))
for (i in seq_len(nrow(model_comparison))) {
  row <- model_comparison[i, ]
  model_lines <- c(model_lines, paste0(row$modelo, " & ", row$parametros, " & ", fmt(row$aic, 1), " & ", fmt(row$r2, 4), " & ", row$gl, " ", tex_br))
}
writeLines(c(model_lines, "\\bottomrule\\end{tabular}"), file.path(args[1], "tabela-modelos.tex"))
elasticity_lines <- c("\\begin{tabular}{lrrr}\\toprule", paste0("Mudança; outro fixo & Estimativa & IC inferior & IC superior ", tex_br, "\\midrule"))
for (i in seq_len(nrow(elasticities))) {
  row <- elasticities[i, ]; other <- if (row$fator == "N") "L" else "N"
  label <- paste0("$", row$fator, "$; $", other, "=", row$outro, "$")
  elasticity_lines <- c(elasticity_lines, paste0(label, " & ", fmt(row$estimativa, 3), " & ", fmt(row$baixo, 3), " & ", fmt(row$alto, 3), " ", tex_br))
}
writeLines(c(elasticity_lines, "\\bottomrule\\end{tabular}"), file.path(args[1], "tabela-elasticidades.tex"))

# Interação do modelo por combinação: razão de razões em relação a N=128, L=64.
inter_terms <- grep(":", names(coef(model)), value = TRUE)
inter_ci <- confint(model)[inter_terms, , drop = FALSE]
inter_lines <- c("\\begin{tabular}{lrrr}\\toprule", paste0("Comparação & Razão & IC inferior & IC superior ", tex_br, "\\midrule"))
for (name in inter_terms) {
  n <- sub(".*factor\\(N\\)([0-9]+):.*", "\\1", name)
  l <- sub(".*factor\\(L\\)([0-9]+).*", "\\1", name)
  label <- paste0("$N=", n, "; L=", l, "$")
  inter_lines <- c(inter_lines, paste0(label, " & ", fmt(exp(coef(model)[name]), 3), " & ",
    fmt(exp(inter_ci[name, 1]), 3), " & ", fmt(exp(inter_ci[name, 2]), 3), " ", tex_br))
}
writeLines(c(inter_lines, "\\bottomrule\\end{tabular}"), file.path(args[1], "tabela-interacoes.tex"))
