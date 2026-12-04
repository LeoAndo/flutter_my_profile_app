"""Give each compiled Web entrypoint a content-based URL before deployment."""

import hashlib
from pathlib import Path
import re
import sys


def fingerprint_web(build_directory: Path) -> str:
    entrypoint = build_directory / "main.dart.js"
    digest = hashlib.sha256(entrypoint.read_bytes()).hexdigest()[:16]
    entrypoint_url = f"main.dart.js?v={digest}"
    index = build_directory / "index.html"
    pattern = re.compile(r"""(["'])main\.dart\.js(?:\?v=[0-9a-f]{16})?\1""")
    replacements = {}

    for path in (index, build_directory / "flutter_bootstrap.js"):
        if not path.is_file():
            continue
        text = path.read_text(encoding="utf-8")
        if pattern.search(text):
            replacements[path] = pattern.sub(
                lambda match: f"{match[1]}{entrypoint_url}{match[1]}", text
            )

    # The custom HTML contains the build config and startup-error listener.
    # Fail before publishing if a future Flutter template changes this format.
    if index not in replacements:
        raise ValueError("No main.dart.js URL found in the generated index.html")

    # Use a query parameter so older cached HTML still points to an existing
    # file after the next deployment, even when its content hash has changed.
    for path, text in replacements.items():
        path.write_text(text, encoding="utf-8")
    return entrypoint_url


if __name__ == "__main__":
    directory = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("build/web")
    print(f"Versioned Web entrypoint: {fingerprint_web(directory)}")
