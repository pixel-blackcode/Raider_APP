#!/usr/bin/env bash
# Adresse du Worker des photos (Cloudflare R2, D-81) à compiler dans l'app :
# seulement s'il répond, sinon vide (l'app garde Supabase Storage).
URL="${MEDIA_WORKER_URL:-https://rider-media.ridergroup.workers.dev}"
# Le Worker « Hello World » initial répond aussi : on exige {"ok":true}.
if curl -fsS --max-time 15 "$URL/health" 2>/dev/null | grep -q '"ok":true'; then
  echo "$URL"
else
  echo "::warning::Worker des photos injoignable ($URL) : photos sur Supabase Storage." >&2
  echo ""
fi
