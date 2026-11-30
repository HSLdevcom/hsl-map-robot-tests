import os
from dotenv import load_dotenv

load_dotenv(".env")
HEADLESS = os.getenv("HEADLESS", "true")

EXAMPLE_URL = os.getenv("EXAMPLE_URL", "https://example.com")
HSL_MAP_PUBLISHER_LOCAL_URL = os.getenv("HSL_MAP_PUBLISHER_LOCAL_URL", "http://localhost:3000")
HSL_MAP_PUBLISHER_DEV_URL = os.getenv("HSL_MAP_PUBLISHER_DEV_URL", "https://dev.kartat.hsl.fi/julkaisin/")
HSL_MAP_PUBLISHER_PROD_URL = os.getenv("HSL_MAP_PUBLISHER_PROD_URL", "https://kartat.hsl.fi/julkaisin/")

HSL_MAP_PUBLISHER_USER = os.getenv("HSL_MAP_PUBLISHER_USER", "")
HSL_MAP_PUBLISHER_PASSWORD = os.getenv("HSL_MAP_PUBLISHER_PASSWORD", "")

# Material type configurations
# Used by Generate And Download Material For Material Type keyword
MATERIAL_CONFIG = {
    "stop_posters": {
        "id": "stop_posters",
        "name": "Pysäkkijuliste",
        "results_dir": "results/stop_posters",
    },
    "timetables": {
        "id": "timetables",
        "name": "Aikataulu",
        "results_dir": "results/timetables",
    }
}
