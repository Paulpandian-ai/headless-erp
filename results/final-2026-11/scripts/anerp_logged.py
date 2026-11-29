import logging, sys
logging.basicConfig(level="INFO", format="%(asctime)s %(levelname)s %(name)s: %(message)s", stream=sys.stderr)
from anerp.cli import app
sys.argv = ["anerp", *sys.argv[1:]]
app()
