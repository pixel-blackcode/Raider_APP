// Remplace {{CONTACT_EMAIL}} dans les pages publiques (admin_web/*.html)
// par l'adresse de contact de l'équipe (variable GitHub CONTACT_EMAIL).
// Sans adresse : les liens deviennent un texte neutre (aucune adresse
// personnelle n'est jamais publiée).
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';

const dir = process.argv[2] || 'admin_web';
const email = (process.env.CONTACT_EMAIL || '').trim();
if (email && !/^[^\s@<>"]+@[^\s@<>"]+\.[a-z]{2,}$/i.test(email)) {
  console.error(`Adresse de contact invalide : ${email}`);
  process.exit(1);
}
const fallback = "l'équipe Rider Group (adresse de contact bientôt disponible)";
for (const name of readdirSync(dir).filter((f) => f.endsWith('.html'))) {
  const path = `${dir}/${name}`;
  let html = readFileSync(path, 'utf8');
  if (!html.includes('{{CONTACT_EMAIL}}')) continue;
  html = email
    ? html.replaceAll('{{CONTACT_EMAIL}}', email)
    : html.replace(/<a href="mailto:\{\{CONTACT_EMAIL\}\}[^"]*">\{\{CONTACT_EMAIL\}\}<\/a>/g, fallback)
        .replaceAll('{{CONTACT_EMAIL}}', fallback);
  writeFileSync(path, html);
}
if (!email) console.log('::warning::Variable CONTACT_EMAIL absente : pages publiées sans adresse de contact.');
