import subprocess
import sys
from pathlib import Path

script = Path(__file__).resolve().parent / "package_vsix.py"
subprocess.run([sys.executable, str(script)], check=True)
