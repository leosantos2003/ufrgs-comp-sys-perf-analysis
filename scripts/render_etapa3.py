#!/usr/bin/env python3
"""Verifica o ambiente congelado e renderiza o caderno R da Etapa 3."""
from __future__ import annotations

import os
from pathlib import Path
import shutil
import subprocess
import sys

from render_analysis import ROOT, resolve_quarto


def main() -> int:
    quarto = resolve_quarto(os.environ.get("QUARTO", "quarto"))
    rscript = shutil.which("Rscript")
    if not quarto or not rscript:
        print("Etapa 3 requer Rscript e Quarto; instale-os ou defina QUARTO=/caminho/para/quarto.", file=sys.stderr)
        return 1
    env = os.environ.copy()
    env["ETAPA3_ROOT"] = str(ROOT)
    env["R_PROFILE_USER"] = str(ROOT / "scripts" / "etapa3-profile.R")
    version = subprocess.run([quarto, "--version"], check=True, text=True, capture_output=True).stdout.strip()
    if version != "1.10.18":
        print(f"Etapa 3 requer Quarto 1.10.18; encontrado: {version}.", file=sys.stderr)
        return 1
    env["ETAPA3_QUARTO_VERSION"] = version
    result = subprocess.run([rscript, str(ROOT / "scripts" / "check_etapa3_env.R")], cwd=ROOT, env=env)
    if result.returncode:
        return result.returncode
    staging = ROOT / "analysis" / ".rendered-etapa3"
    staging.mkdir(parents=True, exist_ok=True)
    result = subprocess.run([quarto, "render", str(ROOT / "analysis" / "etapa3.qmd"), "--output-dir", str(staging)], cwd=ROOT, env=env)
    if result.returncode:
        return result.returncode
    output = staging / "etapa3.html"
    if not output.is_file() or output.stat().st_size == 0:
        print("Quarto não produziu o HTML esperado.", file=sys.stderr)
        return 1
    # Remover espaços ao fim das linhas geradas mantém o HTML auditável no Git.
    html = output.read_text(encoding="utf-8")
    output.write_text("\n".join(line.rstrip() for line in html.split("\n")), encoding="utf-8")
    (ROOT / "results").mkdir(exist_ok=True)
    shutil.move(str(output), str(ROOT / "results" / output.name))
    shutil.rmtree(staging)
    print("Caderno renderizado: results/etapa3.html")
    return 0


if __name__ == "__main__":
    sys.exit(main())
