"""Verify optional Assembly pathways and applied studios."""

import argparse
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


ROOT = Path(__file__).resolve().parents[1]
PROJECTS = {
    "ASM-11-asm13-expansion-ideas-and-next-steps": (
        "helper.c", "Relocation lab passed."
    ),
    "ASM-27-asm13-expansion-ideas-and-next-steps-supplemental-2": (
        "compare.c", "Architecture comparison lab passed."
    ),
    "ASM-28-asm13-expansion-ideas-and-next-steps-supplemental-3": (
        None, "Packed lane lab passed."
    ),
    "ASM-01-assembly-lab-15": (
        None, "Stack trace studio passed."
    ),
    "ASM-02-assembly-lab-16": (
        None, "ABI integration studio passed."
    ),
    "ASM-03-assembly-lab-17": (
        "model.c", "Reverse trace studio passed."
    ),
    "ASM-29-applied-studio-15-assembly-lab-15-supplemental-2": (
        None, "Stack locals practice passed."
    ),
    "ASM-30-applied-studio-15-assembly-lab-15-supplemental-3": (
        None, "Recursive sum practice passed."
    ),
    "ASM-31-applied-studio-16-assembly-lab-16-supplemental-2": (
        None, "Mixed-width ABI practice passed."
    ),
    "ASM-32-applied-studio-16-assembly-lab-16-supplemental-3": (
        None, "Callback ABI practice passed."
    ),
    "ASM-33-applied-studio-17-assembly-lab-17-supplemental-2": (
        "model.c", "Mode dispatch practice passed."
    ),
    "ASM-34-applied-studio-17-assembly-lab-17-supplemental-3": (
        "model.c", "Hexadecimal loop practice passed."
    ),
}


def run(*args, cwd, check=True):
    return subprocess.run(args, cwd=cwd, check=check, capture_output=True,
                          text=True, timeout=30)


def verify(compiler, build):
    results = []
    for slug, (support, expected) in PROJECTS.items():
        for role in ("starter", "solution"):
            source = ROOT / slug / role
            exe = build / "lab"
            files = ["main.c", "routine.S"]
            if support is not None:
                files.append(support)
            run(compiler, "-Wall", "-Wextra", "-Werror", "-std=c17",
                *files, "-o", exe, cwd=source)
            result = run(exe, cwd=build, check=False)
            if role == "starter":
                assert result.returncode == 1 and result.stderr and not result.stdout, slug
            else:
                assert (result.returncode, result.stdout.strip(), result.stderr) == (
                    0, expected, ""
                ), slug
            results.append({"project": slug, "role": role, "exitCode": result.returncode})

    relocation = ROOT / next(iter(PROJECTS)) / "solution"
    obj = build / "relocation.o"
    run(compiler, "-c", "routine.S", "-o", obj, cwd=relocation)
    assert "route_weight" in run("nm", "-u", obj, cwd=build).stdout
    assert "route_weight" in run("objdump", "-r", obj, cwd=build).stdout

    comparison = ROOT / "ASM-27-asm13-expansion-ideas-and-next-steps-supplemental-2" / "solution"
    for target in ("x86_64-linux-gnu", "aarch64-linux-gnu"):
        listing = build / f"{target}.s"
        run("clang", f"--target={target}", "-O2", "-S",
            "compare.c", "-o", listing, cwd=comparison)
        assert "mix_words:" in listing.read_text(), target
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cc", required=True)
    parser.add_argument("--proof", type=Path, required=True)
    args = parser.parse_args()
    with TemporaryDirectory(prefix="assembly-archive-") as temp:
        results = verify(args.cc, Path(temp))
    args.proof.parent.mkdir(parents=True, exist_ok=True)
    args.proof.write_text(json.dumps({
        "compiler": args.cc,
        "roleContracts": results,
        "elfRelocationVerified": True,
        "compilerListingsVerified": ["x86_64-linux-gnu", "aarch64-linux-gnu"],
    }, indent=2) + "\n")


if __name__ == "__main__":
    main()
