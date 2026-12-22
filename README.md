# Gather Meal Prep

Gather is a local Spring Boot app. Recipes are stored in `data/recipes.csv` next to the project, including ingredient data and multiline instructions.

## Run locally

Requirement: Java 17 or newer. The included Maven wrapper downloads Maven 3.9.11 on first use if needed.

To download the project dependencies on Windows, run:

```cmd
install-dependencies.cmd
```

Then start the app from this directory:

```powershell
.\mvnw.cmd spring-boot:run
```

Then open <http://127.0.0.1:8173>. This uses the same local origin as the earlier standalone preview, so previously saved browser recipes can be migrated into the CSV on first launch. Keep the app running while using Gather; opening `index.html` directly does not connect to the CSV backend.

The CSV path can be changed with `GATHER_RECIPE_FILE`. The recipe-box screen also offers JSON export/import for portable backups.
