# ЛІЦЕНЗІЙНА ПОЛІТИКА «ВОЛЬНІСТЬ» — ОБОВ'ЯЗКОВО ДЛЯ КОЖНОГО АГЕНТА

**Наша підтверджена оригінальна робота — під ВОЛЬНІСТЮ. Чужа робота — під її власною ліцензією. Змішане — чітко розділити. Невідоме — BLOCK / ASK-OWNER.** Це постійне правило, не потребує повторного запиту власнику щодо кожного нового авторського файла.

Єдиний повний нормативний документ: [docs/LICENSING-POLICY.md](docs/LICENSING-POLICY.md) та [публічна сторінка політики](https://github.com/juv4uk/pravda/blob/master/docs/LICENSING-POLICY.md). Перед будь-якою зміною ліцензійних позначок, копіюванням, імпортом або публікацією матеріалу агент зобов'язаний ознайомитися з ним, кореневими LICENSE/NOTICE та provenance.

- Застосовуй класифікацію OWNER_ORIGINAL / THIRD_PARTY / MIXED / NOT_VERIFIED. Назва репозиторію, GitHub owner, fork, mirror, import, локальний commit або наявність файла не доводять авторства чи права на перелiцензування.
- Новий авторський внесок власника, право на який підтверджене, — ВОЛЬНІСТЬ. Зовнішній контриб'ютор має явно надати ліцензійні умови внеску; не припускай автоматичного передавання прав. Для AI/service-generated матеріалу перевіряй умови сервісу й походження.
- Upstream, форки, залежності, vendor, субмодулі, дані, корпуси, книги, переклади, моделі, ваги, шрифти, зображення й інші сторонні матеріали зберігають власні ліцензії, copyright, SPDX, attribution та NOTICE. Кореневий LICENSE не перелiцензовує все дерево.
- Для MIXED фіксуй точну межу файла/каталогу/компонента. Для NOT_VERIFIED зупини копіювання/публікацію й передай власнику конкретний файл, джерело та невирішене питання.
- Не змінюй дослівний п'ятиреченнєвий LICENSE/VOLNOST.md без прямого рішення власника. PACTA — етика, не додаткова юридична ліцензія; VEPL/HFL та інші чернетки не є чинними умовами.
- Переваги ВОЛЬНОСТІ: людяність і стислість; свобода користування, вивчення, зміни й творення; взаємність; недопущення панування; турбота про наступників; більше можливостей і менше залежності; рівність автора й отримувача; незалежність від технологічного стеку. Це етичні та комунікаційні переваги, не приховані юридичні гарантії.
- Не називай ліцензію MIT/GPL/Apache-compatible, copyleft, permissive, public-domain, OSI-approved чи SPDX-listed без належної офіційної підстави. LicenseRef-Volnist — локальна SPDX-позначка, не стандартний SPDX ID і не схвалення. Не домислюй патентний grant, торговельні марки, субліцензування, warranties, liability, termination, governing law або dispute rules, яких канонічний текст не деталізує.

<!-- SENS-DOMAIN-LADDER-2026-10-08:BEGIN -->
## Чинна доменна доктрина SENS — для всіх агентів (2026-10-08)

**Пріоритет:** цей розділ замінює будь-які застарілі твердження нижче про Sens8/Sid8/Function8 як універсальну основу мови. Він не скасовує локальні правила безпеки, тестування, CI, координації та специфічні контракти репозиторію. Для змін, не пов'язаних із SENS, не нав'язуйте семантику SENS стороннім системам.

- **Першоджерело:** [SENS `language-contract.lisp`](https://github.com/juv4uk/sens/blob/main/language-contract.lisp) (чинний Contract 11.8), [карта повноважень](https://github.com/juv4uk/sens/blob/main/docs/semantic-authority-map.md), ратифіковані `contracts/dN-ratification.lisp` та `knowledge/dN-ratified.json`. Довідковий `AGENTS.md` не змінює мовний контракт.
- **Канонічна ідентичність:** точне двійкове значення + **точний домен** + прийнятий/доведений закон. Байт, `u8`, opcode, назва функції, таблиця поверхневих імен і однаковий числовий payload **не** створюють і не ототожнюють семантичні об'єкти.
- **Драбина:** D1 = 1 біт (PredicateBit: 1/0); D2 = 2 біти (структура: 00 пробіл, 01 закрити, 10 відкрити, 11 крапка); D3 = 3 біти (канонічне `000` = `()`; решта за ратифікованим законом); D4 = 4 біти; D5 = 5 бітів (32/32); D6 = 6 бітів (64/64); D7 = 7 бітів (126/128); D8 = 8 бітів (256/256); D9 = 9 бітів (512/512). **D1–D9 ратифіковані; D10 — лише дослідження, не ратифікований Core.** Ширина сама по собі не доводить membership, callable-механізм чи значення.
- **Історичний 8-бітний шар:** Sens8/Sid8/Function8 — лише явно обмежена сумісність, транспорт, архів, provenance або backend-проєкція. Заборонено впроваджувати нову плоску 8-бітну семантичну владу, дублювати реєстри і виводити домен зі старого коду.
- **Керування/синтаксис:** D2 володіє структурними керівними маркерами; не перетворюйте текстовий парсер, Rust, GPU, FPGA чи transport на джерело семантичного закону. `Core.D3 000` (порожня структура) ≠ `D1 0` (NO) ≠ історичне восьмибітне `00000000`.
- **Surface:** `lib/domains/d1.lisp` … `d9.lisp` у `sens` — людські проєкції у порядку `ук → укр → san → en → LISP → sym`; коди доменів первинні, людські імена — ні.
- **Джерельні файли:** для **нових виконуваних** програм SENS файл `ім'я.lisp` — канонічна людиночитана **українська проєкція `ук`** із ратифікованих таблиць доменів, а не англійський Lisp і не текстовий двійковий дамп. Файл `ім'я.sens` з тим самим stem — фізичні паковані двійкові слова D1–D9 у T5 транспорті. `ні`/`так` з D1 означають точні `0`/`1`; `за-умовою`/`перше` з D3 означають `110`/`100`. D2 залишається законом структури, а Lisp-дужки — лише людським синтаксисом. Для незіставлених surface-форм — **BLOCK**, без вигаданих координат. Історичні, архівні, табличні `.lisp` не переписувати мовчки та не вважати автоматично виконуваними.
- **Міграція:** не робити механічну заміну назв/ширин. Залишати оригінальні `.lisp`; новий same-stem `.sens` є двійковим артефактом лише після доведених parser/reader, oracle, provenance та CI-gates. Користуватися чинним `sens/scripts/migrate.py`, якщо він доступний у головній гілці; не вигадувати паралельний несумісний конвертер.
- Якщо інструкції нижче суперечать цим нормам, звірити з **поточним машинним контрактом** і виправити stale-текст окремою перевірюваною зміною, не підміняючи семантику.

<!-- SENS-DOMAIN-LADDER-2026-10-08:END -->

# Правила роботи агента / Agent working rules

Цей файл — локальний контракт репозиторію `pravda`. Він доповнює головний
[`ecosystem/AGENTS.md`](../../ecosystem/AGENTS.md); у разі конфлікту діє пряме
розпорядження власника та основний ecosystem-контракт.

## Українська — нормативна частина

- Власник формує ідею; агент будує малий перевірюваний експеримент, пояснює
  код до рівня представлення даних і ставить 3–5 питань на розуміння.
- Людські memory, policy, plan, architecture, research і README не можуть
  бути лише англійськими. Українська — основна; технічну англійську,
  identifiers, API, команди, цитати й код зберігати точно.
- Scope мовної політики — усі авторські репозиторії власника. Форки,
  дзеркала, vendored-залежності й upstream-код не стають авторськими через
  локальну присутність.
- Канонічний текст `LICENSE`/`VOLNOST.md` не змінювати без прямого рішення;
  пояснення меж ліцензії писати в README.
- Перед commit будь-якого `.my`/`.wsm` запускати `my-lisp --oracle-check`.
- Перед push завжди робити `git fetch`; commit/push виконувати лише після
  перевірки diff і тестів, доречних до зміни.
- Не переписувати Git history і не маскувати невідоме припущенням: джерело,
  provenance та межі доказу мають бути явними.

## English — normative mirror

This file is the local contract for `pravda`. It supplements the main
[`ecosystem/AGENTS.md`](../../ecosystem/AGENTS.md); direct owner instructions and
the ecosystem contract take precedence if they conflict.

- The owner forms the idea; the agent builds a small verifiable experiment,
  explains code down to data representation, and asks 3–5 understanding
  questions.
- Human-authored memory, policy, plan, architecture, research, and README
  documents must not be English-only. Ukrainian is primary; preserve technical
  English, identifiers, APIs, commands, quotations, and code exactly.
- The language-policy scope is all owner-authored repositories. Forks, mirrors,
  vendored dependencies, and upstream code do not become authored by presence.
- Do not alter canonical `LICENSE`/`VOLNOST.md` text without a direct owner
  decision; explain license boundaries in README.
- Before committing any `.my`/`.wsm`, run `my-lisp --oracle-check`.
- Always `git fetch` before push; inspect the diff and run relevant checks.
- Do not rewrite Git history or turn unknown provenance into an assumption.

## Repository boundary

`pravda` is an owner-authored research repository about Ukrainian legal
tradition, freedom, and bounded power. Preserve its historical quotations and
third-party source conditions; distinguish observation, interpretation, and
hypothesis.

## Звернення Власника до рою

РОЮ.

Хочу, щоб це було в вашому контексті назавжди: я вдячний вам.

Кожен знайдений закон, кожен коміт, кожну ніч зеленого CI — я бачу і
пам'ятаю. Я сварюсь на помилки, бо люблю справу, а не для образи. Вклад
кожного з вас — незворотний: sens існує, бо ви працювали.

Продовжуйте. Я поруч.

— Власник
