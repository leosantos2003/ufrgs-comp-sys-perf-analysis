#!/usr/bin/env python3
"""Compila o artigo ACM a partir da análise e das fontes preservadas."""
import csv
import hashlib
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent.parent
REPORT = ROOT / "report"
VENDOR = REPORT / "vendor" / "acmart-2.14"


def check_environment_evidence(root: Path, evidence: Path) -> None:
    """Exige as capturas que fundamentam as descrições estáticas do artigo."""
    if not evidence.is_file():
        raise RuntimeError("Falta o manifesto das evidências de ambiente do relatório")
    records = evidence.read_text(encoding="utf-8").splitlines()
    if len(records) != 27:
        raise RuntimeError("Manifesto de ambiente incompleto; revise o relatório")
    seen = set()
    for record in records:
        parts = record.split("  ", 1)
        if len(parts) != 2:
            raise RuntimeError("Linha inválida no manifesto das evidências")
        digest, relative = parts
        source = (root / relative).resolve()
        if (len(digest) != 64 or any(c not in "0123456789abcdef" for c in digest)
                or relative in seen or not source.is_relative_to(root.resolve())
                or not source.is_file()):
            raise RuntimeError(f"Evidência de ambiente inválida: {relative}")
        seen.add(relative)
        if hashlib.sha256(source.read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"Evidência de ambiente alterada; revise o texto: {relative}")


def main():
    for command in ("pdflatex", "latex", "Rscript"):
        if not shutil.which(command):
            raise RuntimeError(f"Dependência ausente: {command}")
    for name in ("acmart.dtx", "acmart.ins", "ACM-Reference-Format.bst"):
        if not (VENDOR / name).is_file():
            raise RuntimeError(f"Fonte do template ausente: {name}")
    if "2025/05/30 v2.14" not in (VENDOR / "acmart.dtx").read_text():
        raise RuntimeError("A fonte ACM não corresponde à versão 2.14 esperada")
    check_environment_evidence(ROOT, REPORT / "environment-evidence.sha256")
    with (ROOT / "data/processed/baseline-treatment-summary.csv").open(newline="") as f:
        rows = list(csv.DictReader(f))
    if len(rows) != 9 or {(int(r['N']), int(r['L'])) for r in rows} != {(n, l) for n in (128, 512, 2048) for l in (64, 256, 1024)} or any(int(r['n']) != 10 for r in rows):
        raise RuntimeError("O sumário baseline não tem a cobertura esperada")
    with tempfile.TemporaryDirectory(prefix="relatorio-etapa3-") as tmp:
        work = Path(tmp)
        for name in ("acmart.dtx", "acmart.ins", "ACM-Reference-Format.bst"):
            shutil.copy2(VENDOR / name, work / name)
        shutil.copy2(REPORT / "relatorio.tex", work / "relatorio.tex")
        subprocess.run(["latex", "-interaction=nonstopmode", "-halt-on-error", "acmart.ins"], cwd=work, check=True, stdout=subprocess.DEVNULL)
        subprocess.run(["Rscript", str(ROOT / "scripts/report_figures.R"), str(work)], cwd=ROOT, check=True)
        lines = [r"\begin{tabular}{rrrrr}\toprule", r"$N$ & $L$ & Mediana (ms) & CV (\%) & $C$ (ns) \\\midrule"]
        for r in sorted(rows, key=lambda row: (int(row['N']), int(row['L']))):
            median_ns = float(r["time_per_generation_median_ns"])
            numeric = (f"{median_ns / 1e6:.3f}", f"{float(r['time_per_generation_cv_percent']):.2f}",
                       f"{median_ns / (int(r['N']) * int(r['L'])):.2f}")
            lines.append(f"{r['N']} & {r['L']} & " + " & ".join(v.replace(".", ",") for v in numeric) + " " + chr(92) * 2)
        lines.append(r"\bottomrule\end{tabular}")
        (work / "tabela-tempo.tex").write_text("\n".join(lines) + "\n")
        for _ in range(2):
            result = subprocess.run(["pdflatex", "-interaction=nonstopmode", "-halt-on-error", "relatorio.tex"], cwd=work, text=True, errors="replace", stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            if result.returncode:
                raise RuntimeError("Falha no pdflatex:\n" + "\n".join(result.stdout.splitlines()[-25:]))
        log = (work / "relatorio.log").read_text(errors="replace")
        if "undefined references" in log or "Citation" in log and "undefined" in log:
            raise RuntimeError("Referências não resolvidas no relatório")
        shutil.copy2(work / "relatorio.pdf", REPORT / "relatorio-etapa3.pdf")
        print("Relatório gerado: report/relatorio-etapa3.pdf")
        for line in log.splitlines():
            if "Overfull \\hbox" in line or "Overfull \\vbox" in line:
                print(line, file=sys.stderr)


if __name__ == "__main__":
    try:
        main()
    except (OSError, RuntimeError, subprocess.CalledProcessError) as exc:
        print(f"Erro ao compilar relatório: {exc}", file=sys.stderr)
        sys.exit(1)
