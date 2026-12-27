import glob
from pathlib import Path
import re
import sys


def replace_tool_changes(file_path):
    path = Path(file_path)

    if not path.is_file():
        print(f"Error: File '{file_path}' not found.")
        return

    # Read the file content
    content = path.read_text(encoding="utf-8")

    # Equivalent to Vim's: %s/T\([0-9]\{1,3\}\)\s\+M0\?6/G65 P8000 A1. T\1./g
    pattern = r"T(\d{1,3})\s+M0?6"
    replacement = r"G65 P8000 A1. T\1."

    # Perform the global substitution
    updated_content, count = re.subn(pattern, replacement, content)

    # Write the changes back to the file
    path.write_text(updated_content, encoding="utf-8")
    print(f"Updated '{path.name}': {count} replacement(s) made.")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python add_macro.py <file1.nc> [file2.nc ...]")
        sys.exit(1)

    for arg in sys.argv[1:]:
        # Expand wildcards (like *.nc) for Windows PowerShell/CMD
        matched_files = glob.glob(arg)

        if not matched_files:
            print(f"No files matched: '{arg}'")
            continue

        for file_path in matched_files:
            replace_tool_changes(file_path)