
from pathlib import Path
import duckdb

# ==========================================
# PROJECT CONFIGURATION
# ==========================================

PROJECT_ROOT = Path(__file__).resolve().parent.parent

DATA_DIR = PROJECT_ROOT / "data"
OUTPUT_DIR = PROJECT_ROOT / "outputs"

# Source files
CSV_PATH = DATA_DIR / "db_transac.csv"
MCG_PATH = DATA_DIR / "mcg_list.xlsx"
DICTIONARY_PATH = DATA_DIR / "Diccionario.xlsx"

# DuckDB database
DB_PATH = PROJECT_ROOT / "masterplop.duckdb"


# ==========================================
# VALIDATE SOURCE FILES
# ==========================================

REQUIRED_FILES = [
    CSV_PATH,
    MCG_PATH,
    DICTIONARY_PATH
]

missing_files = [
    file for file in REQUIRED_FILES
    if not file.exists()
]

if missing_files:
    raise FileNotFoundError(
        f"Missing source files: {missing_files}"
    )


# ==========================================
# DATABASE CONNECTION
# ==========================================

def get_connection(read_only=True):

    connection = duckdb.connect(
        database=str(DB_PATH),
        read_only=read_only
    )

    return connection