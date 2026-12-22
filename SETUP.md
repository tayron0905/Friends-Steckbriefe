# Einrichtung: Supabase + Vercel

## 1. Supabase
1. Öffne dein Supabase-Projekt oder erstelle ein neues.
2. Gehe zu **SQL Editor → New query**.
3. Kopiere den vollständigen Inhalt von `supabase/schema.sql` hinein und führe ihn aus.
4. Unter **Project Settings → API** kopierst du Project URL und den anon/public (publishable) Key.

## 2. Lokal testen
1. `cp .env.example .env.local`
2. Trage `VITE_SUPABASE_URL` und `VITE_SUPABASE_ANON_KEY` ein.
3. `npm install` und danach `npm run dev`.

## 3. Vercel veröffentlichen
1. In Vercel **Add New → Project** öffnen.
2. GitHub-Repository `tayron0905/Friends-Steckbriefe` importieren.
3. Framework Preset **Vite**, Build Command `npm run build`, Output Directory `dist`.
4. Unter Environment Variables diese Werte setzen: `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`.
5. Deploy klicken.

## Datenschutz / Hinweise
- Die Website erfordert eine Anmeldung, um das Verzeichnis zu sehen.
- Private Adresse und Telefonnummer liegen in einer separaten Tabelle, die ausschließlich der jeweilige Besitzer lesen und ändern darf.
- Eine SQL-Funktion gibt Adresse/Telefon nur aus, wenn die Person die jeweilige Freigabe bewusst aktiviert hat.
- Keine Supabase service-role keys in Vercel-Frontend-Variablen oder in GitHub eintragen.
- Für einen öffentlichen Launch sollten zusätzlich Datenschutzerklärung, Impressum und ein geeignetes Alters-/Moderationskonzept ergänzt werden.
