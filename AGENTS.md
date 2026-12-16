# ПОЛІТИКА ЗАСТОСУВАННЯ «ВОЛЬНОСТЕЙ» — ОБОВ'ЯЗКОВО ДЛЯ АГЕНТІВ

**Наша підтверджена оригінальна робота власника — під ВОЛЬНІСТЮ. Чужі роботи — під ліцензіями їхніх правовласників. Змішане — розділити. Невідоме — NOT_VERIFIED / BLOCK / ASK-OWNER.** Це постійний вибір власника: агент не повинен щоразу перепитувати про ліцензію нового підтвердженого авторського файла.

Канонічна повна політика для всіх репозиторіїв: [ecosystem/docs/policy/VOLNOSTI-AND-AUTHORSHIP.md](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/VOLNOSTI-AND-AUTHORSHIP.md). Єдине публічне дзеркало: [docs/LICENSING-POLICY.md](docs/LICENSING-POLICY.md). Реєстр походження: [ecosystem/docs/policy/REPOSITORIES-LICENSE-AUDIT.md](https://github.com/juv4uk/ecosystem/blob/master/docs/policy/REPOSITORIES-LICENSE-AUDIT.md).

- Класифікуй кожний матеріал як OWNER_ORIGINAL / THIRD_PARTY / MIXED / NOT_VERIFIED. GitHub owner, назва репозиторію, fork, mirror, import, commit або наявність файла не доводять авторства чи права на перелiцензування.
- Для OWNER_ORIGINAL застосовуй ВОЛЬНОСТІ у межах підтвердженого права власника. Для зовнішнього контриб'ютора потрібна явна ліцензійна заява/умова внеску та підтверджене право її надати; не припускай автоматичного передавання прав.
- Для AI/service-generated результату перевіряй умови сервісу, походження вхідних матеріалів і право на подальше використання/ліцензування. Такий результат не стає автоматично авторською роботою власника.
- Зберігай чужі LICENSE, COPYING, NOTICE, SPDX, copyright, attribution та provenance. Кореневий LICENSE не перелiцензовує upstream, залежності, книги, переклади, корпуси, моделі чи медіа.
- Переваги задуму: зрозумілість і стислість; свобода користування, вивчення, зміни й творення нового; взаємність; відмова від панування над наступниками; більше можливостей і менше залежності; рівність автора й отримувача; технологічна нейтральність. Це етичні/комунікаційні переваги, не приховані юридичні гарантії.
- Не називай ВОЛЬНОСТІ MIT/GPL/Apache-compatible, OSI-approved, public domain, copyleft чи permissive без офіційної підстави. LicenseRef-VOLNOSTI — локальний SPDX LicenseRef, не стандартний SPDX short ID і не схвалення.
- Не змінюй п'ятиреченнєвий LICENSE/VOLNOSTI.md без прямого рішення власника; PACTA — етичне пояснення, VEPL/HFL — нератифіковані чернетки.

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
- Канонічний текст `LICENSE`/`VOLNOSTI.md` не змінювати без прямого рішення;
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
- Do not alter canonical `LICENSE`/`VOLNOSTI.md` text without a direct owner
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


<!-- OWNER-DSTU-9112-SYSTEM-B-20261216:BEGIN -->
## Українська латиниця — ДСТУ 9112:2021, система Б

Для кожної нової латинської проєкції **українського тексту** в авторських матеріалах застосовувати **ДСТУ 9112:2021, систему Б**: таблицю 10 для транслітерації новоукраїнського тексту та таблицю 12 для ретранслітерації. Кириличний текст залишається канонічним; англійські переклади пишуться англійською й не транслітеруються.

Контрольні форми: **Вишня → Vyshnja**, **Україна → Ukrajina**, **Київ → Kyjiv**, **Запоріжжя → Zaporizhzhja**. Система Б використовує диграфи та контекстні правила (зокрема для й і ь); не замінювати її саморобною посимвольною таблицею.

Це не дозвіл масово перейменовувати чинні шляхи, API, ABI, package/crate/unit names, команди, протоколи чи інші машинні ідентифікатори. Для таких змін потрібна окрема сумісна міграція. Не змінювати upstream, vendor, форки, дзеркала, сторонні тексти, цитати, чужі назви, LICENSE або NOTICE. Паспортні форми за Постановою КМУ №55 — окремий адміністративний контекст.

Нормативний опис, повний scope та першоджерела: https://github.com/juv4uk/ecosystem/blob/master/docs/policy/UKRAINIAN-LATINIZATION-DSTU-9112-2021.md
<!-- OWNER-DSTU-9112-SYSTEM-B-20261216:END -->
