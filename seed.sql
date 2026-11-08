-- =============================================================
--  Game registry seed / upsert
--  Run after schema.sql. Re-runnable — adding a new game means
--  adding one row here and one object in ../games.json.
--
--  score_order: 'desc' = higher is better, 'asc' = lower is better.
--  max_score   : anything above this is rejected by submit_score().
--                Floor of 1,000,000 for every points-based game so a
--                strong round is never thrown away; raise it further
--                when a game's bonuses can multiply past that.
-- =============================================================

insert into public.games
  (slug, title, subtitle, emoji, url, score_label, score_order, max_score, sort_order)
values
  ('claw-machine',
   'תפוס ת''פרס',
   '30 שניות — כוונו את הטופר ותפסו כמה שיותר פרסים',
   '🧸',
   'https://gilmagnum.github.io/Claw-Machine/',
   'נקודות', 'desc', 1000000, 3),

  ('hoops',
   'סל הרחוב',
   'מושכים לכיוון הסל — שלוש קליעות ברצף ומצב אש',
   '🏀',
   'https://gilmagnum.github.io/Hoops/',
   'נקודות', 'desc', 1000000, 5),

  ('area-conquer',
   'סוגר שטחים',
   'כבשו 75% מהלוח בלי שהכדורים יפגעו בקו',
   '🟪',
   'https://gilmagnum.github.io/area-conquer/',
   'נקודות', 'desc', 10000000, 40),

  -- hardest first, matching the order the hub shows these three in
  ('catchit-hard',
   'תפוס''תו! · קשה',
   '20 שניות, יותר קופים ופחות מטרות',
   '🔴',
   'https://gilmagnum.github.io/catchit-/',
   'נקודות', 'desc', 1000000, 70),

  ('catchit-normal',
   'תפוס''תו! · רגיל',
   '30 שניות לתפוס כמה שיותר',
   '🟡',
   'https://gilmagnum.github.io/catchit-/',
   'נקודות', 'desc', 1000000, 71),

  ('catchit-easy',
   'תפוס''תו! · קל',
   '40 שניות לתפוס כמה שיותר',
   '🟢',
   'https://gilmagnum.github.io/catchit-/',
   'נקודות', 'desc', 1000000, 72),

  ('snake-memory',
   'שביל הנחש',
   'לזכור את התבנית ולשחזר אותה באצבע',
   '🐍',
   'https://gilmagnum.github.io/Snake-memory/',
   'נקודות', 'desc', 1000000, 50),

  ('pizza-chef',
   'פיצה ארקייד',
   'בצק, רוטב, גבינה — ולתפוס את הקומבו',
   '🍕',
   'https://gilmagnum.github.io/Pizza-Chef/',
   'נקודות', 'desc', 1000000, 30),

  ('find-the-ace',
   'אס־פרס קזינו',
   'למצוא את 4 האסים בכמה שפחות קלפים',
   '🃏',
   'https://gilmagnum.github.io/Find-the-Ace/',
   -- cards drawn, lower is better: 52 is the whole deck, so it IS the ceiling
   'קלפים', 'asc', 52, 60),

  ('penalty-king',
   'מלך הפנדלים',
   '30 שניות מול השוער — כוונו, בעטו, ואספו בונוסים',
   '⚽',
   'https://gilmagnum.github.io/Penalty-King/',
   -- the frenzy stacks x2 bonuses, so a strong round clears a million; keep the ceiling well clear
   'נקודות', 'desc', 10000000, 20),

  ('brick-breaker',
   'שובר לבנים',
   'נפצו את כל הלבנים ואספו כוחות־על',
   '🧱',
   'https://gilmagnum.github.io/Brick-Breaker/',
   'נקודות', 'desc', 1000000, 10)

on conflict (slug) do update set
  title       = excluded.title,
  subtitle    = excluded.subtitle,
  emoji       = excluded.emoji,
  url         = excluded.url,
  score_label = excluded.score_label,
  score_order = excluded.score_order,
  max_score   = excluded.max_score,
  sort_order  = excluded.sort_order;
