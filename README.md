# Friends-Steckbriefe

Eine moderne, responsive Steckbrief-Webseite für deinen Freundeskreis und deine TikTok-Community.

## Funktionen
- Registrierung und Anmeldung mit Supabase Auth
- Persönliche Steckbriefe anlegen, bearbeiten und löschen
- Bereiche „Meine Freunde“ und „TikTok Community“
- Suche nach Vorname, Nachname, Spitzname und Beschreibung
- Adresse und Telefonnummer standardmäßig privat; Freigabe pro Feld
- Mobile- und Desktop-Layout
- GitHub Actions Build-Workflow und Vercel-Deployment

## Stack
React · TypeScript · Vite · Supabase · Vercel

## Einrichtung
Die vollständige Anleitung steht in [SETUP.md](./SETUP.md). Das SQL-Schema liegt in [supabase/schema.sql](./supabase/schema.sql).

## Deployment
Importiere dieses Repository in Vercel. Build: `npm run build`, Output: `dist`. Setze die Umgebungsvariablen `VITE_SUPABASE_URL` und `VITE_SUPABASE_ANON_KEY`.

**Wichtig:** Verwende ausschließlich den Supabase anon/publishable Key im Frontend. Niemals den service-role Key veröffentlichen.
