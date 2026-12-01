# The Recipe Room
## Deploy for free
1. Create a public GitHub repository named recipe-room. Upload the contents of this ZIP (not the ZIP itself) to its root. Never upload your secret cookbook UUID or backups.
2. In Settings > Pages, select Deploy from a branch, main, / (root), then Save. Open the published HTTPS URL.
3. On iPhone, open in Safari, tap Share > Add to Home Screen. On desktop use the browser install option where available.
## Shared storage
1. Create a free Supabase project at https://supabase.com. In SQL Editor run the supplied setup.sql once.
2. Copy the project URL and legacy public anon key from project settings/API keys. Never use a service-role or secret API key.
3. Generate a random UUID using the browser developer console: crypto.randomUUID(). Treat this as a password; anyone with it and the public project details can read or modify the cookbook. Do not use a guessable UUID. This is a simple bearer-secret design, not individual user authentication.
4. In the app Settings, enter the project URL, anon key and UUID. Connect. If you already have local recipes, export a backup first. On the first device choose Upload local copy to initialize the shared cookbook. On the second device enter the same details and connect; do not upload its empty local copy.
5. Changes sync after edits and the app polls every 15 seconds. Avoid editing simultaneously or while offline on multiple devices: whole-cookbook last-write-wins sync can overwrite changes. Export regular backups. Free service quotas and inactivity policies apply.
## Website imports
Direct URL import works only for sites that permit cross-origin browser access and publish Recipe JSON-LD. Many popular sites block it. For those, open the recipe website and copy ingredients/instructions into the manual editor, or paste its Recipe JSON-LD into the import dialog. No third-party proxy is configured. Imported fields can be edited before saving.
## Usage notes
One meal per day, shopping list groups identical ingredient lines rather than converting units, serving calculator scales leading numeric quantities and ASCII fractions (not ranges or written quantities). Photos uploaded locally count toward browser storage limits; prefer small photos. Offline access requires one successful online load; remote photo URLs may not load offline. Backups contain all cookbook data but not connection credentials. Keep backups private.
## Verification
JavaScript syntax checked with Node. Live hosting, browser installation and Supabase sync require testing after deployment; not verified against a live account.
