-- Conversation de club : nouveau type de conversation (dans sa propre
-- migration, car une valeur d'énumération ajoutée ne peut être utilisée
-- qu'après validation de la transaction qui l'ajoute).
alter type public.conversation_kind add value if not exists 'club';
