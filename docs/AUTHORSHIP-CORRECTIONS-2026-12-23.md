# Виправлення історичної атрибуції авторства в репозиторіях власника

**Дата:** 2026-12-23  
**Автор творів:** [AHAPXICT](https://github.com/juv4uk)  
**GitHub-ідентичність власника:** `juv4uk`

Цей запис виправляє значення історичних Git-метаданих у перевірених авторських репозиторіях. Оновлення 23.12.2026 розширило початкову перевірку ще на чотири проєкти. Авторські твори належать власникові. Claude, Junie та інші програмні інструменти не є людьми й не є авторами або співавторами. Їхні назви в `Co-authored-by`, `Author` або `Committer` не створюють авторства, частки авторства чи прав на твір.

## Підсумок перевірки основних гілок

| Репозиторій | Машинні `Co-authored-by` | Агентські Git Author/Committer |
|---|---:|---:|
| [cml](https://github.com/juv4uk/cml) | 1 (Junie) | 80 комітів |
| [gp107-nvidia-re](https://github.com/juv4uk/gp107-nvidia-re) | 9 (Claude) | 53 коміти |
| [fpga-lisp](https://github.com/juv4uk/fpga-lisp) | 106 (Claude) | не виявлено в перевіреній історії основної гілки |
| [mccarthy-eval](https://github.com/juv4uk/mccarthy-eval) | 25 (Claude) | не виявлено в перевіреній історії основної гілки |
| [esp32-pendulum](https://github.com/juv4uk/esp32-pendulum) | 8 (Claude) | не виявлено в перевіреній історії основної гілки |

Підрахунок виконано за commit history віддалених основних гілок, доступної через GitHub на 2026-12-23. Це аудит історії основних гілок, а не твердження про кожен прихований ref або недоступний об'єкт Git.

## Неправдиві машинні трейлери співавторства

Наведені нижче повідомлення комітів містять назви моделей/інструментів у полі `Co-authored-by`. Ці рядки є несанкціонованою атрибуцією інструмента як співавтора і не визначають авторство творів.

| Репозиторій | Виявлені ідентичності |
|---|---|
| cml | `Junie <junie@jetbrains.com>` |
| gp107-nvidia-re | `Claude <noreply@anthropic.com>`; `Claude Sonnet 5.5 <noreply@anthropic.com>` |
| fpga-lisp | `Claude Sonnet 5 <noreply@anthropic.com>`; `Claude Sonnet 5.5 <noreply@anthropic.com>` |
| mccarthy-eval | `Claude Sonnet 5 <noreply@anthropic.com>`; `Claude Sonnet 5.5 <noreply@anthropic.com>`; `Claude Opus 5.5 <noreply@anthropic.com>` |
| esp32-pendulum | `Claude Sonnet 5 <noreply@anthropic.com>`; `Claude Sonnet 5.5 <noreply@anthropic.com>` |

Приклади точних історичних записів:

- [cml b8f723a7](https://github.com/juv4uk/cml/commit/b8f723a73e1825e5f4889aae03f604e6ad276db5) — Junie.
- [gp107 928e802f](https://github.com/juv4uk/gp107-nvidia-re/commit/928e802fbd670c157d5f91a450d65e1898a57235) — Claude.
- [fpga-lisp 5babcad2](https://github.com/juv4uk/fpga-lisp/commit/5babcad29a2321c24d9b911a9b2a90d93d561d14) — Claude Sonnet 5.5.
- [mccarthy-eval 1195da66](https://github.com/juv4uk/mccarthy-eval/commit/1195da66243f8a498f65f909e8423547a48c0a41) — Claude Opus 5.5.
- [esp32-pendulum 602c7166](https://github.com/juv4uk/esp32-pendulum/commit/602c7166187c3cba6bacd575392e5ba6f7370dbd) — Claude Sonnet 5.5.

## Агентські Git Author/Committer у двох репозиторіях

У CML виявлено 80 комітів із такими службовими ідентичностями:

- `wsm agent <agents@wsm.invalid>` — 78 комітів;
- `sens agent <agents@sens.invalid>` — 2 коміти.

Приклади: [f4ed14ae](https://github.com/juv4uk/cml/commit/f4ed14ae88eb4cae66932ad4714659b54e85f311), [21809bbc](https://github.com/juv4uk/cml/commit/21809bbc1742a739e96b094081a12d283ec90dea), [cb9c3f6d](https://github.com/juv4uk/cml/commit/cb9c3f6d896cf5b4de57dc7e153b3a820ca7d1df).

У GP107 виявлено 53 коміти:

- `wsm-os-lisp agent <agents@wsm-os-lisp.invalid>` — 26 комітів;
- `gp107-nvidia-re agent <agents@gp107-nvidia-re.invalid>` — 27 комітів.

Приклади: [817f3a1f](https://github.com/juv4uk/gp107-nvidia-re/commit/817f3a1f8564b770bf916521afa853f7b7c83870), [60e7b40e](https://github.com/juv4uk/gp107-nvidia-re/commit/60e7b40e60a620d27cf10a748070898c58d50af1), [bbed4d73](https://github.com/juv4uk/gp107-nvidia-re/commit/bbed4d7372eeda71d5b87e6a56c6c8864067513f).

Це службові `.invalid` адреси та назви агентів, а не GitHub-ідентичність власника. Вони не є авторським іменем AHAPXICT.

## Локальна нормалізація Git і межі GitHub

У семи перевірених репозиторіях є кореневі .mailmap; у п'яти з них є відповідності для машинних Author/Committer identities, знайдених аудитом:

- [cml/.mailmap](https://github.com/juv4uk/cml/blob/master/.mailmap) зіставляє wsm agent і sens agent з локальною канонічною ідентичністю juv4uk.
- [gp107-nvidia-re/.mailmap](https://github.com/juv4uk/gp107-nvidia-re/blob/master/.mailmap) зіставляє wsm-os-lisp agent і gp107-nvidia-re agent з juv4uk.
- [wsm-lazarus/.mailmap](https://github.com/juv4uk/wsm-lazarus/blob/main/.mailmap) зіставляє wsm-lazarus agent і SENS agent з juv4uk.
- [wsm-target-contract/.mailmap](https://github.com/juv4uk/wsm-target-contract/blob/main/.mailmap) зіставляє wsm-target-contract agent з juv4uk.
- [laya-real-world-validation/.mailmap](https://github.com/juv4uk/laya-real-world-validation/blob/master/.mailmap) зіставляє agent з juv4uk.

Додатково локальні .mailmap є в [natural-tuner](https://github.com/juv4uk/natural-tuner/blob/main/.mailmap) та [wsm-desktop](https://github.com/juv4uk/wsm-desktop/blob/main/.mailmap); вони містять інші службові відповідності.
Git застосовує `.mailmap` до локального показу Author/Committer у командах на кшталт `git log`, `git shortlog` і `git blame` ([документація Git](https://git-scm.com/docs/gitmailmap)). Але `.mailmap` **не змінює commit objects і не виправляє GitHub-відображення**: обговорення GitHub Community #212676 від 11 листопада 2026 року є запитом додати підтримку `.mailmap` до GitHub UI й прямо зазначає, що GitHub ігнорує цей файл ([обговорення](https://github.com/orgs/community/discussions/212676)). Отже, попереднє твердження, що `.mailmap` уже виправив видиме авторство на GitHub, було неправильним. Наявні файли корисні лише для локальної нормалізації Git.

Жоден `.mailmap` не переписує текстові `Co-authored-by` trailers. GitHub трактує такі trailers як спосіб атрибуції кількох авторів ([GitHub Docs](https://docs.github.com/en/pull-requests/how-tos/commit-changes/creating-a-commit-with-multiple-authors)). Тому старі машинні trailers і далі залишаються у відповідних повідомленнях комітів і можуть показуватися як співавторство на GitHub.

## Справжні людські записи збережено

- У CML трейлер `Co-authored-by: pratyaksha <pratyaksha@localhost>` у [804eed35](https://github.com/juv4uk/cml/commit/804eed35fec46dd9ac6ca72bcd858759877fb050) не включено до машинних порушень і не змінюється.
- У GP107 трейлер власника `Co-authored-by: juv4uk <juv4uk@users.noreply.github.com>` у [f798023b](https://github.com/juv4uk/gp107-nvidia-re/commit/f798023b5c8bcbbe3a22c988e9c502e64b442c70) не є машинною атрибуцією і не включено до машинних порушень.
- Зовнішні людські автори, upstream-авторство, ліцензійні повідомлення й NOTICE не переписуються.

## Додатково перевірені авторські репозиторії · 23.12.2026

Тут наведено результати пошуку точних машинних trailer-ів у commit search. Це нижня межа для запитів, обрізаних лімітом 100 результатів; числа не слід трактувати як повний аудит усіх refs.

| Репозиторій | Знайдені машинні trailer-и | Кількість результатів пошуку |
|---|---|---:|
| [sens](https://github.com/juv4uk/sens) | Claude | не менше 100 (ліміт пошуку — 100) |
| [natural-tuner](https://github.com/juv4uk/natural-tuner) | `wsm agent <agents@wsm.invalid>` | 47 |
| [shiva-sutras](https://github.com/juv4uk/shiva-sutras) | Claude / Claude Sonnet | не менше 100 (ліміт пошуку — 100) |
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop) | `wsm-agent <agent@wsm.local>` | 3 |

Перевірені приклади:

- [sens e84da1b8](https://github.com/juv4uk/sens/commit/e84da1b83606f228102b3788ee00b2a17648ddec) — `Co-authored-by: Claude`; коміт від 13.12.2026.
- [natural-tuner 2e5dfdd7](https://github.com/juv4uk/natural-tuner/commit/2e5dfdd761a16030929362c668018a091ff770a0) — `Co-authored-by: wsm agent`; коміт від 05.12.2026.
- [shiva-sutras f831eecd](https://github.com/juv4uk/shiva-sutras/commit/f831eecdb5ec2a26d8fdb247c6d94c7174fde08b) — `Co-Authored-By: Claude Sonnet 5.5`; коміт від 13.12.2026.
- [wsm-desktop 4b8e92aa](https://github.com/juv4uk/wsm-desktop/commit/4b8e92aa227118d72789ae3fb6042c5d6f463af6) — `Co-authored-by: wsm-agent`; коміт від 21.12.2026.

Окремо: у WSM Desktop трапляється один trailer `Co-authored-by: AHAPXICT` — це псевдонім власника, а не машинна ідентичність. Він не зарахований до машинних записів. Самостійні записи про AHAPXICT у тексті повідомлень комітів також не є машинним авторством.

## Додатковий аудит чотирьох WSM-репозиторіїв · основні гілки · 23.12.2026

Цей зріз доповнює пошук trailer-ів вище перевіркою commit history основних гілок через GitHub API. Межі вибірки наведено явно: це не перевірка прихованих refs, усіх старих гілок чи GitHub-generated PR refs.

| Репозиторій | Перевірена історія `main` | Машинний Author/Committer | Машинні `Co-authored-by` |
|---|---:|---:|---:|
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop) | перші 4000 комітів (40 сторінок) | 21 Author; 20 підтверджених Committer | 7 комітів, 8 trailer-рядків |
| [wsm-os](https://github.com/juv4uk/wsm-os) | 122 коміти (2 сторінки; далі порожньо) | 0 виявлених агентських Author; 2 локальні Committer `user@desktop.lan` | 61 коміт із Claude |
| [wsm-os-lisp](https://github.com/juv4uk/wsm-os-lisp) | 1096 комітів (11 сторінок; далі порожньо) | 73 коміти | 28 комітів, 30 trailer-рядків |
| [gx3201q-vyshnia](https://github.com/juv4uk/gx3201q-vyshnia) | 3 коміти (вся доступна `main`) | не виявлено | не виявлено |

### wsm-desktop

Машинні Author-ідентичності у перевіреній історії `main`:

- `Vyakarana <vyakarana@volnosti.local>` — 14 комітів;
- `agent <agent@localhost>` — 4;
- `wsm-agent <agent@example.invalid>` — 1;
- `WSM agent <agent@users.noreply.github.com>` — 1;
- `wsm-agent <agent@localhost>` — 1.

Підтверджені приклади: [ea9fc5f19c82](https://github.com/juv4uk/wsm-desktop/commit/ea9fc5f19c8206f106728859dede02c6c23aed22), [16cc84dd](https://github.com/juv4uk/wsm-desktop/commit/16cc84ddaaa409facc7de298fd6b25be1cb6ebbe), [8131eb32](https://github.com/juv4uk/wsm-desktop/commit/8131eb32bd79b5a3a873b5310ab9e3cb08db4f72), [73c58bda](https://github.com/juv4uk/wsm-desktop/commit/73c58bda5be4b5a3a873b5310ab9e3cb08db4f72).

У 7 commit messages знайдено 8 машинних trailer-рядків:

- `wsm-agent <agent@wsm.local>` — 2;
- `wsm-ci-agent <ci-agent@users.noreply.github.com>` — 2;
- `Kistochka Agent <agent@users.noreply.github.com>` — 1;
- `Kistochka agent <agent@volnosti.invalid>` — 1;
- `wsm-agent <agent@volnosti.local>` — 1;
- `agent <agent@localhost>` — 1.

Приклади: [4b8e92aa](https://github.com/juv4uk/wsm-desktop/commit/4b8e92aa227118d72789ae3fb6042c5d6f463af6), [7019cd01](https://github.com/juv4uk/wsm-desktop/commit/7019cd012d47e07224744e3372edc3a69bd77f3d), [111e9928](https://github.com/juv4uk/wsm-desktop/commit/111e992806bd54b929083e6604ad57866b142ec7), [62a68c8e](https://github.com/juv4uk/wsm-desktop/commit/62a68c8ea536b633adf519c2af061d68866a6ca6).

Кореневий `.mailmap` у цьому репозиторії вже містить канонізацію відомих агентських Author/Committer identities. Невідомий committer `V <v@v>` у [160c7d1d](https://github.com/juv4uk/wsm-desktop/commit/160c7d1d247c111bf2b63fe6ab69ddf422012122) не віднесено до машинних і не переназначено: його походження не підтверджене.

### wsm-os

У 61 commit message присутній машинний `Co-Authored-By: Claude`; Author і Committer у цих записах — власник `juv4uk`. Приклади: [30bf2f6d](https://github.com/juv4uk/wsm-os/commit/30bf2f6d7c89bdbafbd8d83345ba7b6483213bba), [446b889c](https://github.com/juv4uk/wsm-os/commit/446b889c54edc3f6dc10670d40e948af010f23dd).

Два старі коміти мають локальний committer `user <user@desktop.lan>`: [c848a63f](https://github.com/juv4uk/wsm-os/commit/c848a63fcdfc63337641c1efc28d9e7bd73062dd) і [96891563](https://github.com/juv4uk/wsm-os/commit/968915635bcd37ea2eccfecb2a7afcea81edb7db). Кореневий `.mailmap` тепер локально відображає цю ідентичність як `juv4uk`.

### wsm-os-lisp

У 1096 перевірених комітах `main` знайдено 73 коміти з машинним Author і Committer:

- `github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>` — 20;
- `agent <agent@sens.local>` — 16;
- `sens agent <agents@sens.invalid>` — 11;
- `wsm-os-lisp agent <agents@wsm-os-lisp.invalid>` — 26.

Приклади: [76a706c9](https://github.com/juv4uk/wsm-os-lisp/commit/76a706c9068b483c4579da6d2a989a70cb1f6d42), [f4682755](https://github.com/juv4uk/wsm-os-lisp/commit/f46827551acb3fe8a26a742333cc7e3386880b15), [35ce9503](https://github.com/juv4uk/wsm-os-lisp/commit/35ce95035e0a8ebccf03a76f6d289053cba7a591), [bd8bed50](https://github.com/juv4uk/wsm-os-lisp/commit/bd8bed503f8810906801e0fbd68320eacf6c452f).

У 28 commit messages є машинні co-author trailers: 18 `Claude Sonnet 5`, 8 `Claude Sonnet 5.5`, 2 `Claude` і 2 `sens agent` у двох комітах (останні числа trailer-рядків перетинаються: у кожному з двох комітів є і Claude, і sens agent). У 15 комітах також є приватні `Claude-Session` trailers.

Кореневий `.mailmap` тепер локально відображає чотири виявлені машинні Author/Committer identities — `github-actions[bot]`, `agent@sens.local`, `sens agent` і `wsm-os-lisp agent` — на GitHub-ідентичність власника. Це не змінює GitHub UI і не видаляє жодного co-author trailer.

### Публічне відображення виправлення

У README `wsm-os` і `wsm-os-lisp` додано посилання на цей реєстр. `.mailmap` у `wsm-desktop`, `wsm-os` і `wsm-os-lisp` корисний для локального `git log`/`git shortlog`, але GitHub web UI його ігнорує; це підтверджує [GitHub Community discussion #212676](https://github.com/orgs/community/discussions/212676). Отже, ці файли не видаються за фізичне виправлення відображення на GitHub.

## Принцип виправлення

**Машина не має суб'єктності й не може бути автором або співавтором.** AI-модель, агент, компілятор чи інший програмний інструмент є засобом роботи. Його назва в Git trailer `Co-authored-by`, у полі Git Author або Committer не надає йому авторства, частки авторства, прав на твір чи права на визнання співавтором. Авторська робота, створена власником, належить авторові AHAPXICT; Git-коміти від його імені створюються через GitHub-ідентичність `juv4uk`. Сторонні людські автори й upstream-метадані залишаються недоторканими.

## Посилення запобіжників після додаткового наказу · 23.12.2026

У шести репозиторіях із раніше задокументованими машинними trailers оновлено `.github/workflows/human-authorship-guard.yml`. Перевірка для нових push і pull request тепер додатково розпізнає Junie, OpenCode, Windsurf, Codeium, Devin, Aider, Cline, Roo Code, Sourcegraph Cody, Tabnine, Amazon Q, DeepSeek, Qwen, Mistral та Grok у Author/Committer і `Co-authored-by`:

- [wsm-lazarus](https://github.com/juv4uk/wsm-lazarus/commit/ce1c8ed45928d331e7bfb4902d40069195579e68)
- [wsm-graalvm](https://github.com/juv4uk/wsm-graalvm/commit/d4357e66b337b7fb970bd07a0c2084a0c7a575ff)
- [wsm-my-lisp](https://github.com/juv4uk/wsm-my-lisp/commit/8db69a62f7c0398e69437fb7e5c53c81da64bc55)
- [wsm-target-contract](https://github.com/juv4uk/wsm-target-contract/commit/db4b6d5d05028299114dc00b9d10d15d339a988d)
- [wsm-cuda](https://github.com/juv4uk/wsm-cuda/commit/117e81edb740c831fa4173edec5dc1d4adc78004)
- [laya-real-world-validation](https://github.com/juv4uk/laya-real-world-validation/commit/40916b7f9cd83f9d202e705191a45af1b5145304)

GitHub API підтвердив, що Author і Committer усіх шести нових комітів належать акаунту `juv4uk`. Push-перевірки для цих SHA: `wsm-lazarus`, `wsm-graalvm` і `wsm-my-lisp` завершилися `success`; перевірка `wsm-target-contract` і `wsm-cuda` залишалися в черзі; перевірка `laya-real-world-validation` згодом завершилася `success` ([запуск](https://github.com/juv4uk/laya-real-world-validation/actions/runs/51288204908)). Для інших запусків результат не домислюється.

Додаткові корекції:
- [shiva-sutras](https://github.com/juv4uk/shiva-sutras/commit/29974b9502dd63c4a3f530ea8a70cccd3fde176f) — workflow тепер також відхиляє загальні машинні позначки `agent` і `bot`.
- [gx3201q-vyshnia](https://github.com/juv4uk/gx3201q-vyshnia/commit/cf305ebcf09837f94ee6339be065193402a0221a) — розширено чинний workflow, щоб він відхиляв OpenCode, Sourcegraph Cody, JetBrains AI, Continue, SWE-agent та загальні позначки `agent` і `bot`.
- Перевірки цих двох комітів були `queued` під час останнього опитування.

## Статус корекції історії

**Поточний стан: BLOCKED — історичні машинні trailers фізично залишаються в commit messages.** Цей реєстр і посилання з README виправляють публічне пояснення, але не стирають старі рядки `Co-authored-by`. GitHub документує саме ці trailers як механізм атрибуції кількох авторів ([GitHub Docs](https://docs.github.com/en/pull-requests/how-tos/commit-changes/creating-a-commit-with-multiple-authors)); доки текст не переписаний, GitHub може показувати машину як co-author.

Фізичне вилучення потребує побудови нових commit objects для уражених комітів і всіх їхніх нащадків, з незмінними tree, parent relationships, первісними датами та справжніми людськими Author/Committer. Доступний GitHub create-commit механізм не приймає поля Author/Committer, потрібні для точного збереження початкових людських метаданих. Переміщення основної гілки на переписаний ланцюг було б non-fast-forward і потребувало б force update. Чинна політика власника забороняє force-push та обхід branch protection. Тому я не створював підміну історії з втратою людського авторства, дат чи provenance і не переміщував refs.

Коригувальний реєстр не є остаточним очищенням. Наявні `.mailmap` нормалізують лише локальний Git-показ Author/Committer; GitHub UI їх ігнорує, а message trailers не змінюються. Точні приклади й кількості наведено вище; повний перепис без втрати метаданих наразі не має дозволеного шляху публікації.

Отже, до завершення окремої безпечної процедури старі машинні поля залишаються порушенням власної політики атрибуції, а не визнаним авторством машини. Авторське ім'я у творах — AHAPXICT; нові Git-коміти мають належати акаунту власника `juv4uk`, без машинних `Co-authored-by`, `Generated-by` та agent Author/Committer identity.


## Контроль машинної атрибуції нових комітів · 23.12.2026

У дев'яти репозиторіях опубліковано GitHub Actions workflow `.github/workflows/authorship-integrity.yml`. Перевірка запускається для push до основної гілки та pull request. Вона шукає машинні ідентичності в полях Author/Committer і в трейлерах `Co-authored-by`, включно з merge-комітами. Справжні людські імена та облікові записи не відхиляються лише через те, що це не акаунт власника; людські метадані та upstream provenance мають залишатися правдивими.

| Репозиторій | Workflow | Останній коміт із перевіркою | Запуск Authorship integrity |
|---|---|---|---|
| [sens](https://github.com/juv4uk/sens) | [workflow](https://github.com/juv4uk/sens/blob/main/.github/workflows/authorship-integrity.yml) | [a423786](https://github.com/juv4uk/sens/commit/a423786d3f7c3421576b715a1daf88aee07ca4ec) | [у черзі](https://github.com/juv4uk/sens/actions/runs/51288713816) |
| [cml](https://github.com/juv4uk/cml) | [workflow](https://github.com/juv4uk/cml/blob/master/.github/workflows/authorship-integrity.yml) | [9e836d4](https://github.com/juv4uk/cml/commit/9e836d456bc424befc8d875672c140f7f4c2b42d) | [у черзі](https://github.com/juv4uk/cml/actions/runs/51288724289) |
| [fpga-lisp](https://github.com/juv4uk/fpga-lisp) | [workflow](https://github.com/juv4uk/fpga-lisp/blob/master/.github/workflows/authorship-integrity.yml) | [17df5c4](https://github.com/juv4uk/fpga-lisp/commit/17df5c46f1f88381c718d38d09818657628c9c53) | [у черзі](https://github.com/juv4uk/fpga-lisp/actions/runs/51288734070) |
| [gp107-nvidia-re](https://github.com/juv4uk/gp107-nvidia-re) | [workflow](https://github.com/juv4uk/gp107-nvidia-re/blob/master/.github/workflows/authorship-integrity.yml) | [2dfbf34](https://github.com/juv4uk/gp107-nvidia-re/commit/2dfbf342533cf7deebb1648f58e1aed07f3e6803) | [у черзі](https://github.com/juv4uk/gp107-nvidia-re/actions/runs/51288744981) |
| [natural-tuner](https://github.com/juv4uk/natural-tuner) | [workflow](https://github.com/juv4uk/natural-tuner/blob/main/.github/workflows/authorship-integrity.yml) | [4343f23](https://github.com/juv4uk/natural-tuner/commit/4343f23a2846fa1db4bddbb8a37290e586471aa5) | [у черзі](https://github.com/juv4uk/natural-tuner/actions/runs/51288754891) |
| [shiva-sutras](https://github.com/juv4uk/shiva-sutras) | [workflow](https://github.com/juv4uk/shiva-sutras/blob/master/.github/workflows/authorship-integrity.yml) | [aa9ca6b](https://github.com/juv4uk/shiva-sutras/commit/aa9ca6b56afc271626d2f36299f7e2c214201cbb) | [успішно](https://github.com/juv4uk/shiva-sutras/actions/runs/51288763540) |
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop) | [workflow](https://github.com/juv4uk/wsm-desktop/blob/main/.github/workflows/authorship-integrity.yml) | [57eab5e](https://github.com/juv4uk/wsm-desktop/commit/57eab5e7fda0c2aabbab3792397bdb64114e2995) | [у черзі](https://github.com/juv4uk/wsm-desktop/actions/runs/51288773379) |
| [mccarthy-eval](https://github.com/juv4uk/mccarthy-eval) | [workflow](https://github.com/juv4uk/mccarthy-eval/blob/main/.github/workflows/authorship-integrity.yml) | [acd5488](https://github.com/juv4uk/mccarthy-eval/commit/acd54882ffb5a9ce125f9ee95fb7418065d5273e) | [у черзі](https://github.com/juv4uk/mccarthy-eval/actions/runs/51288781947) |
| [esp32-pendulum](https://github.com/juv4uk/esp32-pendulum) | [workflow](https://github.com/juv4uk/esp32-pendulum/blob/master/.github/workflows/authorship-integrity.yml) | [359581f](https://github.com/juv4uk/esp32-pendulum/commit/359581f3dba9980b96b077c95c6b1bdcba487624) | [у черзі](https://github.com/juv4uk/esp32-pendulum/actions/runs/51288791700) |

На момент перевірки запуск Shiva Sutras завершився успішно; інші вісім запусків ще очікували на виконання. Це перевірки CI, а не підтвердження налаштування обов'язкового статусу для merge. Читання налаштувань branch protection/rulesets через підключення GitHub було відхилено з HTTP 403, тому обов'язковість статусу не підтверджена.

## Репозитарні заяви власника про відкликання машинної атрибуції

- [mccarthy-eval — заява про відкликання машинних трейлерів](https://github.com/juv4uk/mccarthy-eval/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md): безпосередньо перевірено 20 повідомлень комітів із Claude у `Co-authored-by`; загальний аудит історії виявив 25 таких результатів.
- [esp32-pendulum — заява про відкликання машинних трейлерів](https://github.com/juv4uk/esp32-pendulum/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md): безпосередньо перевірено 8 повідомлень комітів із Claude у `Co-authored-by`.

README у CML, FPGA-Lisp, GP107, McCarthy Eval та ESP32 Pendulum уточнено: власник відкликав машинну атрибуцію, однак старі commit messages ще не переписані. README у всіх дев'яти репозиторіях містять пояснення про відсутність у машин суб'єктності авторства та посилання на реєстр або локальну заяву.

Ці CI-перевірки запобігають повторному внесенню відомих машинних атрибуцій у перевірювані нові коміти. Вони **не вилучають історичні трейлери** і не переписують старі Author/Committer поля. Історична корекція залишається окремим завданням зі збереженням людського авторства, дат, дерев і батьківських зв'язків та без force-push.


## Оновлення контролю авторства на всіх гілках · 23.12.2026

Попередня таблиця описувала дев'ять workflow, які перевіряли лише основну гілку. Це обмеження усунуто: у 18 репозиторіях уніфіковано контроль для **кожного push до будь-якої гілки** та для pull request. Для першого push нової гілки діапазон визначається від спільного предка з основною гілкою; перевіряються всі нові не-merge коміти.

Перевірка звіряє GitHub account login автора й комітера з `juv4uk`, вимагає налаштовану адресу власника `85576956+juv4uk@users.noreply.github.com` і відхиляє відомі машинні `Co-authored-by` trailers. Отже, цей режим призначений для власних комітів власника й не є способом переписування чи привласнення сторонньої історії. Merge commits окремо не перевіряються; їхні GitHub-generated записи залишаються недоторканими.

| Репозиторій | Workflow | Коміт оновлення |
|---|---|---|
| [wsm-lazarus](https://github.com/juv4uk/wsm-lazarus) | `.github/workflows/human-authorship-guard.yml` | [1f9e8ab](https://github.com/juv4uk/wsm-lazarus/commit/1f9e8ab3668bb2fb39d74ee61d14bae07f8d73e2) |
| [wsm-graalvm](https://github.com/juv4uk/wsm-graalvm) | `.github/workflows/human-authorship-guard.yml` | [79c4ace](https://github.com/juv4uk/wsm-graalvm/commit/79c4acec3d19fb2219d13a8fc374b37bc4d578c4) |
| [wsm-my-lisp](https://github.com/juv4uk/wsm-my-lisp) | `.github/workflows/human-authorship-guard.yml` | [d184f8f](https://github.com/juv4uk/wsm-my-lisp/commit/d184f8f4702ae0d17bc4984c620a81d480ab81f9) |
| [wsm-target-contract](https://github.com/juv4uk/wsm-target-contract) | `.github/workflows/human-authorship-guard.yml` | [c9f5d44](https://github.com/juv4uk/wsm-target-contract/commit/c9f5d4476cb39dc00d62064ffc45b46010b340b5) |
| [wsm-cuda](https://github.com/juv4uk/wsm-cuda) | `.github/workflows/human-authorship-guard.yml` | [585a253](https://github.com/juv4uk/wsm-cuda/commit/585a253cb43bd61edf53ba558921eb4ccdeb47ab) |
| [laya-real-world-validation](https://github.com/juv4uk/laya-real-world-validation) | `.github/workflows/human-authorship-guard.yml` | [ea94603](https://github.com/juv4uk/laya-real-world-validation/commit/ea94603755e2654bb2f0a6dc70758bf871ef0506) |
| [wsm-os](https://github.com/juv4uk/wsm-os) | `.github/workflows/authorship-integrity.yml` | [58e1dc6](https://github.com/juv4uk/wsm-os/commit/58e1dc651cf00f89e7d46373f62aef29fa423e40) |
| [wsm-os-lisp](https://github.com/juv4uk/wsm-os-lisp) | `.github/workflows/authorship-integrity.yml` | [b45bba5](https://github.com/juv4uk/wsm-os-lisp/commit/b45bba5a67d5cbdb977e0abe66b190b9b621b38e) |
| [ecosystem](https://github.com/juv4uk/ecosystem) | `.github/workflows/authorship-integrity.yml` | [e7d86ea](https://github.com/juv4uk/ecosystem/commit/e7d86ea80741a395072599844e6151157b05df5a) |
| [sens](https://github.com/juv4uk/sens) | `.github/workflows/authorship-integrity.yml` | [ac68628](https://github.com/juv4uk/sens/commit/ac68628cdaaa29adcac59ac4bf61678bf5e0d98e) |
| [cml](https://github.com/juv4uk/cml) | `.github/workflows/authorship-integrity.yml` | [aa6ebfe](https://github.com/juv4uk/cml/commit/aa6ebfe8442875cf931095866f88d725a178994c) |
| [fpga-lisp](https://github.com/juv4uk/fpga-lisp) | `.github/workflows/authorship-integrity.yml` | [daf9a98](https://github.com/juv4uk/fpga-lisp/commit/daf9a9845222e813a75315042b9693d410504ace) |
| [gp107-nvidia-re](https://github.com/juv4uk/gp107-nvidia-re) | `.github/workflows/authorship-integrity.yml` | [ff043fc](https://github.com/juv4uk/gp107-nvidia-re/commit/ff043fc67be5161eb0945a6ad10b6306ea76a939) |
| [natural-tuner](https://github.com/juv4uk/natural-tuner) | `.github/workflows/authorship-integrity.yml` | [97b1d57](https://github.com/juv4uk/natural-tuner/commit/97b1d57cecb7deb202afd3dfb18890363110db31) |
| [shiva-sutras](https://github.com/juv4uk/shiva-sutras) | `.github/workflows/authorship-integrity.yml` | [532e382](https://github.com/juv4uk/shiva-sutras/commit/532e382ce581e9a439617d02e19f3202afea6670) |
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop) | `.github/workflows/authorship-integrity.yml` | [3b7fe95](https://github.com/juv4uk/wsm-desktop/commit/3b7fe956be06ef638bcdad7bab2ba2629522e041) |
| [mccarthy-eval](https://github.com/juv4uk/mccarthy-eval) | `.github/workflows/authorship-integrity.yml` | [30dc8b9](https://github.com/juv4uk/mccarthy-eval/commit/30dc8b97e6b40b7c319556c44713f7c9eb619ac7) |
| [esp32-pendulum](https://github.com/juv4uk/esp32-pendulum) | `.github/workflows/authorship-integrity.yml` | [b98dae0](https://github.com/juv4uk/esp32-pendulum/commit/b98dae04e064dbc2cbb14eed42591041932671f2) |

GitHub API-перевірка метаданих усіх 18 commit SHA підтвердила: Author і Committer — `juv4uk`, у повідомленнях цих комітів немає `Co-authored-by`. Це підтверджує правильність авторства саме нових змін. Запуски CI створені push-подіями; їхній результат має оцінюватися окремо за фактичними статусами Actions.

**Межа:** ці workflow блокують відомі порушення в нових власних комітах. Вони не переписують наявну Git-історію, не видаляють старі trailers і не доводять обов'язковість статусу для злиття, оскільки доступ до branch protection/rulesets через GitHub integration відсутній.

## Аудит ще шести авторських репозиторіїв · 23.12.2026

Перевірено основні гілки та вибірки commit metadata. Результати відокремлюють підтверджені машинні trailers, машинні Author/Committer і широкі пошукові збіги.

| Репозиторій | Машинні Co-authored-by | Машинні Git Author/Committer | Приклад |
|---|---:|---:|---|
| [ukrainian-books](https://github.com/juv4uk/ukrainian-books) | 3 коміти з Claude Sonnet 5.5 | Не виявлено у вибірці останніх 100 комітів | [e7ce3f51](https://github.com/juv4uk/ukrainian-books/commit/e7ce3f51d01aa90ea75c5ad2ded2422b7b8396e8) |
| [natural-tuner](https://github.com/juv4uk/natural-tuner) | 47 збігів wsm agent зафіксовано вище | Щонайменше 62 збіги машинних ідентичностей серед останніх 500 перевірених комітів | [a0a17018](https://github.com/juv4uk/natural-tuner/commit/a0a1701811f15b665d0442ad1393f33c4b1046d0), [89310675](https://github.com/juv4uk/natural-tuner/commit/89310675bfdf14f82926be286d9b44651bbc18e0) |
| [radio-log](https://github.com/juv4uk/radio-log) | 39 збігів із Claude | Не виявлено у вибірці останніх 100 комітів | [a465e3af](https://github.com/juv4uk/radio-log/commit/a465e3af8da8fd2d45c2dd5c0a7b3dff26489771) |
| [vault-semantic-mcp](https://github.com/juv4uk/vault-semantic-mcp) | 26 збігів із Claude | Не виявлено у вибірці останніх 79 комітів | [effd6878](https://github.com/juv4uk/vault-semantic-mcp/commit/effd6878e3624bff75ffe9fc757bf48e7e92a3b1) |
| [my-idea](https://github.com/juv4uk/my-idea) | 98 широких збігів пошуку; не всі окремо підтверджені як машинні | Не виявлено у вибірці останніх 100 комітів | [83da64ba](https://github.com/juv4uk/my-idea/commit/83da64baea8026f0fa51d32922baa1e967827a10) |
| [swift-learning](https://github.com/juv4uk/swift-learning) | 3 коміти з Claude Sonnet 5.5 | Не виявлено у вибірці останніх 82 комітів | [1b849dd1](https://github.com/juv4uk/swift-learning/commit/1b849dd1a64e3e951637aa6f705480fa1fa19033) |

Для my-idea 98 — широкі збіги пошуку, а не підтверджений підсумок 98 порушень. Для п'яти репозиторіїв, крім natural-tuner, остання вибірка комітів не виявила машинних Author/Committer; це не доводить відсутності таких записів у всій історії. Для natural-tuner 62 — нижня межа в 500 переглянутих комітах.

### Запобіжники та стан виправлень

- [vault-semantic-mcp PR #20](https://github.com/juv4uk/vault-semantic-mcp/pull/20) — злитий; перевірка авторства перед злиттям і push-перевірка успішні.
- [swift-learning PR #29](https://github.com/juv4uk/swift-learning/pull/29) — злитий; перевірка авторства перед злиттям успішна.
- [radio-log PR #55](https://github.com/juv4uk/radio-log/pull/55) — злитий; перевірка авторства перед злиттям успішна.
- [ukrainian-books PR #802](https://github.com/juv4uk/ukrainian-books/pull/802) — відкритий; старіший PR #801 злито, гілку #802 оновлено; нові перевірки очікують завершення.
- [natural-tuner PR #492](https://github.com/juv4uk/natural-tuner/pull/492) — відкритий; гілку узгоджено з останньою main, перевірки очікують завершення.
- [my-idea PR #94](https://github.com/juv4uk/my-idea/pull/94) — відкритий; guard авторства успішний, загальна збірка очікує завершення.

Злиті PR додають захист від повторення порушень, але не видаляють старі trailers з уже опублікованих commit objects.

### Блокер щодо старої історії

Старі машинні trailers і прямі поля Author/Committer ще фізично присутні. Їх вилучення потребує нових commit objects для уражених комітів і нащадків та переміщення гілок на переписаний ланцюг, що змінює SHA і зазвичай вимагає non-fast-forward оновлення refs. Чинна політика власника забороняє force-push і обхід branch protection; доступна операція створення Git-коміту не дозволяє задати первісні author/committer поля для точного збереження людських метаданих. Стару історію не переписано, справжніх людських авторів не підмінено. Це відкритий технічний блокер, а не завершене очищення.

Основний принцип незмінний: **машина не має суб'єктності й не може бути автором або співавтором**. Машинна назва в старому trailer чи Git-полі є хибною атрибуцією, а не визнаним авторством чи часткою прав.

## Розширення захисту на додаткові авторські репозиторії · 23.12.2026

До попереднього переліку додано шість непохідних (не fork) репозиторіїв, де пошук виявив машинні Claude trailers. Усі вони отримали локальну декларацію `AUTHORSHIP-CORRECTION.md` та `.github/workflows/authorship-integrity.yml`:

| Репозиторій | Знайдені Claude trailers | Публічна декларація | Посилання з README |
|---|---:|---|---|
| [spanda](https://github.com/juv4uk/spanda) | 5 | [AUTHORSHIP-CORRECTION.md](https://github.com/juv4uk/spanda/blob/master/AUTHORSHIP-CORRECTION.md) | [README](https://github.com/juv4uk/spanda/commit/54dd32ab8b18e244411ae45bfd28482e0c44fee3) |
| [chess-tauri-zero](https://github.com/juv4uk/chess-tauri-zero) | 10 | [AUTHORSHIP-CORRECTION.md](https://github.com/juv4uk/chess-tauri-zero/blob/master/AUTHORSHIP-CORRECTION.md) | README не виявлено у корені |
| [chebupelka](https://github.com/juv4uk/chebupelka) | 6 | [AUTHORSHIP-CORRECTION.md](https://github.com/juv4uk/chebupelka/blob/main/AUTHORSHIP-CORRECTION.md) | README не містить рядка авторства власника |
| [my-lisp-cyberpunk](https://github.com/juv4uk/my-lisp-cyberpunk) | 55 | [AUTHORSHIP-CORRECTION.md](https://github.com/juv4uk/my-lisp-cyberpunk/blob/main/AUTHORSHIP-CORRECTION.md) | [README](https://github.com/juv4uk/my-lisp-cyberpunk/commit/f2b17237fedb5f82761185e829334be8faffcaff) |
| [my-lisp-panini](https://github.com/juv4uk/my-lisp-panini) | 56 | [AUTHORSHIP-CORRECTION.md](https://github.com/juv4uk/my-lisp-panini/blob/master/AUTHORSHIP-CORRECTION.md) | [README](https://github.com/juv4uk/my-lisp-panini/commit/90bd580ab61551724e894dce0ef1d955edc08168) |
| [sens-futhark](https://github.com/juv4uk/sens-futhark) | є підтверджені збіги; точний рахунок не завершено | [AUTHORSHIP-CORRECTION.md](https://github.com/juv4uk/sens-futhark/blob/main/AUTHORSHIP-CORRECTION.md) | [README](https://github.com/juv4uk/sens-futhark/commit/3ccb3219e1dbcc4a4db499d780c973e3863135e3) |

Декларації відверто зазначають, що старі commit objects ще не переписані. README-посилання додано там, де існував придатний рядок авторства; не створював штучних README для репозиторіїв, де кореневий README не знайдений або де немає підтвердженого рядка власника.

## Остаточний стан уніфікованих workflow після виправлення checkout PR-head · 23.12.2026

У всіх 24 репозиторіях workflow тепер:
- запускається на push будь-якої гілки;
- запускається на відкриття, повторне відкриття та оновлення pull request;
- явно checkout-ить `pull_request.head.sha`, а не службовий merge ref;
- перевіряє всі нові не-merge коміти у відповідному діапазоні;
- вимагає GitHub author/committer login `juv4uk` та canonical noreply email власника;
- відхиляє відомі машинні `Co-authored-by` trailers.

Останній коміт із цим виправленням у кожному репозиторії:

| Репозиторій | Останній workflow commit |
|---|---|
| [wsm-lazarus](https://github.com/juv4uk/wsm-lazarus/commit/77d8ee507aab364400d88da809f10260bcd714f7) | `77d8ee5` |
| [wsm-graalvm](https://github.com/juv4uk/wsm-graalvm/commit/24e99d057d5829809c7a11601729b2ac0bdeba2f) | `24e99d0` |
| [wsm-my-lisp](https://github.com/juv4uk/wsm-my-lisp/commit/f5a11d9838535db39a5ce3cd5dcce8544bb53cc4) | `f5a11d9` |
| [wsm-target-contract](https://github.com/juv4uk/wsm-target-contract/commit/46965d65d91de8d8e1c271a7a22ae41026223b5e) | `46965d6` |
| [wsm-cuda](https://github.com/juv4uk/wsm-cuda/commit/430371f1169f4e2fa8f1b303995957122bf3aa41) | `430371f` |
| [laya-real-world-validation](https://github.com/juv4uk/laya-real-world-validation/commit/4f44099db6b1b1050d40ac317d88654ac645c463) | `4f44099` |
| [wsm-os](https://github.com/juv4uk/wsm-os/commit/eb9efabe1c0f60f68ecdb3ec9135fcca8e7b6899) | `eb9efab` |
| [wsm-os-lisp](https://github.com/juv4uk/wsm-os-lisp/commit/fb06ee61e2e17a134d048df4a43efc06634d594e) | `fb06ee6` |
| [ecosystem](https://github.com/juv4uk/ecosystem/commit/1b48b9c95cbf6106505c07ca6a32bb74c30da8fb) | `1b48b9c` |
| [sens](https://github.com/juv4uk/sens/commit/13837ace42fb9481114c99b847ea6ccb0fb2b81d) | `13837ac` |
| [cml](https://github.com/juv4uk/cml/commit/5dd3c1744f99a6fb42c7c706b96ab3c967b0de5c) | `5dd3c17` |
| [fpga-lisp](https://github.com/juv4uk/fpga-lisp/commit/8fbd24d8975900203c9447ca1774da277789a729) | `8fbd24d` |
| [gp107-nvidia-re](https://github.com/juv4uk/gp107-nvidia-re/commit/f0700574b4b2f55ea230dfc669b097c2c33f2819) | `f070057` |
| [natural-tuner](https://github.com/juv4uk/natural-tuner/commit/2d22a98381f0b01a1c2cd22715712a270131288f) | `2d22a98` |
| [shiva-sutras](https://github.com/juv4uk/shiva-sutras/commit/90ec3bb69b30f36b78f8ca6bd27f801501235f83) | `90ec3bb` |
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop/commit/cdf6ebd4c130fe8b1fe0d0fad7b7b5a49f48a077) | `cdf6ebd` |
| [mccarthy-eval](https://github.com/juv4uk/mccarthy-eval/commit/1c926449883a40f3df1f96cdc94b5112a4de3a2b) | `1c92644` |
| [esp32-pendulum](https://github.com/juv4uk/esp32-pendulum/commit/04294029f13dc80a844f6ef84e2258e085b4b891) | `0429402` |
| [spanda](https://github.com/juv4uk/spanda/commit/2570e075ef285b84cec2b7d20baf282bf177d187) | `2570e07` |
| [chess-tauri-zero](https://github.com/juv4uk/chess-tauri-zero/commit/90d50c41dd868ed456a9ece91ce5e6a84ba3fe09) | `90d50c4` |
| [chebupelka](https://github.com/juv4uk/chebupelka/commit/a68440042bfc1a24154baf1ac46971b031846d13) | `a684400` |
| [my-lisp-cyberpunk](https://github.com/juv4uk/my-lisp-cyberpunk/commit/6fd471d1e5bfd55b82f2c19d11dda0c9cf6e5940) | `6fd471d` |
| [my-lisp-panini](https://github.com/juv4uk/my-lisp-panini/commit/3ff4d085247e42917d010fbed7ce866938a7e557) | `3ff4d08` |
| [sens-futhark](https://github.com/juv4uk/sens-futhark/commit/67be79ab052d14fa59cd569282edbc8e6bdb030c) | `67be79a` |

GitHub metadata was checked for all 24 latest workflow commit SHAs and all 6 local correction-document commits added in this batch. All 30 have Author and Committer `juv4uk` and none contains a `Co-authored-by` line.

**CI execution status at final poll (23.12.2026):** 22 of the 24 latest authorship checks were `queued`; `wsm-my-lisp` completed with `success`; `shiva-sutras` has an active workflow definition but GitHub returned no run for the checked commit. No queued run is a PASS. Branch-protection enforcement remains unverified because the GitHub integration cannot read branch protection/ruleset settings (403).

**Historical status remains BLOCKED:** this is wider preventive coverage and public correction, not physical removal of legacy machine trailers or raw Author/Committer fields. No old commit objects, real human attribution, dates, tags, or branch refs have been rewritten.


## Прямі заяви власника в дев'яти репозиторіях · 23.12.2026

У кожному з наведених репозиторіїв опубліковано локальну заяву, яка прямо відкликає машинну атрибуцію, пояснює підтверджені приклади й розрізняє машинний трейлер від справжніх людських або службових GitHub записів. README кожного репозиторію посилається на локальну заяву та/або центральний реєстр.

| Репозиторій | Заява власника | README | Останній контрольний workflow commit | Запуск |
|---|---|---|---|---|
| [sens](https://github.com/juv4uk/sens) | [локальна заява](https://github.com/juv4uk/sens/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/sens/blob/main/README.md) | [e27a03a](https://github.com/juv4uk/sens/commit/e27a03a5e1bda02d9c2c236260ab6fb4ad2ddb6f) | [queued](https://github.com/juv4uk/sens/actions/runs/51290320916) |
| [cml](https://github.com/juv4uk/cml) | [локальна заява](https://github.com/juv4uk/cml/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/cml/blob/master/README.md) | [9178ba1](https://github.com/juv4uk/cml/commit/9178ba11be45d8cf8e3f5b969fb575420f426a7d) | [queued](https://github.com/juv4uk/cml/actions/runs/51290329348) |
| [fpga-lisp](https://github.com/juv4uk/fpga-lisp) | [локальна заява](https://github.com/juv4uk/fpga-lisp/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/fpga-lisp/blob/master/README.md) | [f6cc3b1](https://github.com/juv4uk/fpga-lisp/commit/f6cc3b17ea7ef582b00450f9f030557d6b1db062) | [queued](https://github.com/juv4uk/fpga-lisp/actions/runs/51290338142) |
| [gp107-nvidia-re](https://github.com/juv4uk/gp107-nvidia-re) | [локальна заява](https://github.com/juv4uk/gp107-nvidia-re/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/gp107-nvidia-re/blob/master/README.md) | [12777a5](https://github.com/juv4uk/gp107-nvidia-re/commit/12777a5db0a837d458241605c994c05d30373e42) | [queued](https://github.com/juv4uk/gp107-nvidia-re/actions/runs/51290348223) |
| [natural-tuner](https://github.com/juv4uk/natural-tuner) | [локальна заява](https://github.com/juv4uk/natural-tuner/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/natural-tuner/blob/main/README.md) | [cedf1cf](https://github.com/juv4uk/natural-tuner/commit/cedf1cfd1c195dad22fcf10bf6c27ef4e95f313e) | [queued](https://github.com/juv4uk/natural-tuner/actions/runs/51290356555) |
| [shiva-sutras](https://github.com/juv4uk/shiva-sutras) | [локальна заява](https://github.com/juv4uk/shiva-sutras/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/shiva-sutras/blob/master/README.md) | [b6c021b](https://github.com/juv4uk/shiva-sutras/commit/b6c021b8e28dac3e77b1a37ff8b6a37303e785e1) | [queued](https://github.com/juv4uk/shiva-sutras/actions/runs/51290366585) |
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop) | [локальна заява](https://github.com/juv4uk/wsm-desktop/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/wsm-desktop/blob/main/README.md) | [427b29d](https://github.com/juv4uk/wsm-desktop/commit/427b29d5e57eb0a1215c1846298939c74e628117) | [queued](https://github.com/juv4uk/wsm-desktop/actions/runs/51290374178) |
| [mccarthy-eval](https://github.com/juv4uk/mccarthy-eval) | [локальна заява](https://github.com/juv4uk/mccarthy-eval/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/mccarthy-eval/blob/main/README.md) | [ce07894](https://github.com/juv4uk/mccarthy-eval/commit/ce078948397f7e1202b635beae6ea2b0cbff1c97) | [queued](https://github.com/juv4uk/mccarthy-eval/actions/runs/51290382041) |
| [esp32-pendulum](https://github.com/juv4uk/esp32-pendulum) | [локальна заява](https://github.com/juv4uk/esp32-pendulum/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [README](https://github.com/juv4uk/esp32-pendulum/blob/master/README.md) | [e5cb752](https://github.com/juv4uk/esp32-pendulum/commit/e5cb752ae3634b6a2f156921fa27d4384dffb31e) | [queued](https://github.com/juv4uk/esp32-pendulum/actions/runs/51290390265) |

Окремо в локальних заявах CML і GP107 тепер прямо відкликано машинні службові ідентичності в Git Author/Committer: CML — 80 комітів (`wsm agent` 78, `sens agent` 2); GP107 — 53 коміти (`wsm-os-lisp agent` 26, `gp107-nvidia-re agent` 27). Це не машинне співавторство в trailer, а окремий тип хибної авторської метаатрибуції. Справжній людський трейлер `pratyaksha` у CML та власний псевдонім `AHAPXICT` у GP107 збережено.

## Оновлена схема попередження для цих дев'яти репозиторіїв

Найновіша версія `.github/workflows/authorship-integrity.yml` у цих дев'яти репозиторіях:
- запускається на push у будь-яку гілку;
- запускається через `pull_request_target`, використовуючи базову версію workflow, а не довіряючи зміненому PR workflow;
- checkout-ить лише Git-об'єкти й не виконує код із PR;
- перевіряє машинні ідентичності в Author і Committer та машинні `Co-authored-by` trailers, включно з merge-комітами;
- не відхиляє справжніх людей лише через те, що вони не є власником репозиторію.

Усі дев'ять останніх workflow-комітів мають GitHub Author і Committer login `juv4uk`. На час останнього опитування всі дев'ять запусків були в стані `queued`; це не є PASS. Обов'язковість статусу для merge все ще не підтверджена: GitHub-інтеграція не надала доступу до branch protection/rulesets (403).

**Залишковий стан:** ці заяви відкликають машинну атрибуцію публічно, але не видаляють старі трейлери та сирі Git Author/Committer поля. Історичне виправлення фізичних commit objects не завершене. Не переписувати й не переміщувати refs без точної збережувальної процедури, яка не підміняє людське авторство, дати, tree, батьківські зв'язки чи upstream provenance і не обходить захист гілок.


## Контрольна публікація останньої версії захисту · 23.12.2026

Останні виправлення workflow у дев'яти репозиторіях перевірено окремо: кожен коміт має GitHub Author і Committer login `juv4uk`. Новий workflow виконує `push` на будь-яку гілку та `pull_request_target`; для PR із форку він читає Git-об'єкти з репозиторію джерела, з правом лише читання й без виконання PR-коду. Перевірка охоплює машинні ідентичності Author/Committer та машинні co-author trailers; справжніх людських авторів не відхиляє лише за іншим ім'ям/акаунтом.

| Репозиторій | Публічна заява | Workflow | Поточний коміт | Запуск |
|---|---|---|---|---|
| [sens](https://github.com/juv4uk/sens) | [заява власника](https://github.com/juv4uk/sens/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/sens/blob/main/.github/workflows/authorship-integrity.yml) | [1d79899](https://github.com/juv4uk/sens/commit/1d7989994889a8ab1db91d08fee82852067493ce) | [queued](https://github.com/juv4uk/sens/actions/runs/51290631096) |
| [cml](https://github.com/juv4uk/cml) | [заява власника](https://github.com/juv4uk/cml/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/cml/blob/master/.github/workflows/authorship-integrity.yml) | [02a175c](https://github.com/juv4uk/cml/commit/02a175cde1bcdb04019b50c4fc141bd4bb85f3a7) | [queued](https://github.com/juv4uk/cml/actions/runs/51290639974) |
| [fpga-lisp](https://github.com/juv4uk/fpga-lisp) | [заява власника](https://github.com/juv4uk/fpga-lisp/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/fpga-lisp/blob/master/.github/workflows/authorship-integrity.yml) | [ac2b093](https://github.com/juv4uk/fpga-lisp/commit/ac2b093af16f6c84dafcad63ac84636ff55bff01) | [queued](https://github.com/juv4uk/fpga-lisp/actions/runs/51290648577) |
| [gp107-nvidia-re](https://github.com/juv4uk/gp107-nvidia-re) | [заява власника](https://github.com/juv4uk/gp107-nvidia-re/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/gp107-nvidia-re/blob/master/.github/workflows/authorship-integrity.yml) | [c030b67](https://github.com/juv4uk/gp107-nvidia-re/commit/c030b678bf472c25e56c9f8c90c1ef05b0e7868c) | [queued](https://github.com/juv4uk/gp107-nvidia-re/actions/runs/51290657982) |
| [natural-tuner](https://github.com/juv4uk/natural-tuner) | [заява власника](https://github.com/juv4uk/natural-tuner/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/natural-tuner/blob/main/.github/workflows/authorship-integrity.yml) | [e6adc7c](https://github.com/juv4uk/natural-tuner/commit/e6adc7c4d89bd117889e54c400191bf630bddbe9) | [queued](https://github.com/juv4uk/natural-tuner/actions/runs/51290665711) |
| [shiva-sutras](https://github.com/juv4uk/shiva-sutras) | [заява власника](https://github.com/juv4uk/shiva-sutras/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/shiva-sutras/blob/master/.github/workflows/authorship-integrity.yml) | [121fd0d](https://github.com/juv4uk/shiva-sutras/commit/121fd0d2c69f9d8b84c55b6c772add5353498cf2) | [queued](https://github.com/juv4uk/shiva-sutras/actions/runs/51290672416) |
| [wsm-desktop](https://github.com/juv4uk/wsm-desktop) | [заява власника](https://github.com/juv4uk/wsm-desktop/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/wsm-desktop/blob/main/.github/workflows/authorship-integrity.yml) | [5ce2b35](https://github.com/juv4uk/wsm-desktop/commit/5ce2b350ba4d5551ec6b5d33204d0b56c0a2b009) | [queued](https://github.com/juv4uk/wsm-desktop/actions/runs/51290680874) |
| [mccarthy-eval](https://github.com/juv4uk/mccarthy-eval) | [заява власника](https://github.com/juv4uk/mccarthy-eval/blob/main/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/mccarthy-eval/blob/main/.github/workflows/authorship-integrity.yml) | [af78795](https://github.com/juv4uk/mccarthy-eval/commit/af787953a78d8d664077d375b20a5299c46bfbf0) | [queued](https://github.com/juv4uk/mccarthy-eval/actions/runs/51290688543) |
| [esp32-pendulum](https://github.com/juv4uk/esp32-pendulum) | [заява власника](https://github.com/juv4uk/esp32-pendulum/blob/master/docs/AUTHORSHIP-ATTRIBUTION-CORRECTION-2026-12-23.md) | [workflow](https://github.com/juv4uk/esp32-pendulum/blob/master/.github/workflows/authorship-integrity.yml) | [949eb1c](https://github.com/juv4uk/esp32-pendulum/commit/949eb1c2c9b22f14041a63224495337b5288b14f) | [queued](https://github.com/juv4uk/esp32-pendulum/actions/runs/51290697756) |

Усі дев'ять запусків на момент опитування стояли в черзі GitHub Actions. Тому результатів PASS ще немає. Статус required check для злиття окремо не підтверджено: читання правил branch protection/rulesets через доступний GitHub-конектор повертає 403.

Заяви власника в усіх дев'яти репозиторіях прямо відкликають машинні трейлери; додатково CML відкликає 80 машинних Git Author/Committer записів, GP107 — 53. Це виправляє публічне значення цих записів, але не змінює старі commit objects.

## Розширений пошук машинних трейлерів у всіх репозиторіях · 23.12.2026

Пошук GitHub за власником `juv4uk` і фразою `Co-authored-by: Claude` повернув сторінку з 100 результатів — це ліміт вибірки, а не повна кількість. У видимих результатах підтверджено такі додаткові приклади поза початковим переліком:

| Репозиторій | Приклад машинного трейлера |
|---|---|
| [ecosystem](https://github.com/juv4uk/ecosystem) | [97cf68e4](https://github.com/juv4uk/ecosystem/commit/97cf68e44f93172d09f05bd9a0a9cbcc7f8cd618) |
| [spanda](https://github.com/juv4uk/spanda) | [e470c6d1](https://github.com/juv4uk/spanda/commit/e470c6d13cc63e1b1f4844c11cdf4c25c4138c74) |
| [wsm-os](https://github.com/juv4uk/wsm-os) | [30bf2f6d](https://github.com/juv4uk/wsm-os/commit/30bf2f6d7c89bdbafbd8d83345ba7b6483213bba) |
| [chess-tauri-zero](https://github.com/juv4uk/chess-tauri-zero) | [f8640807](https://github.com/juv4uk/chess-tauri-zero/commit/f86408073c495ea7200d6d1df8ca4eec46104dcd) |
| [my-lisp-cyberpunk](https://github.com/juv4uk/my-lisp-cyberpunk) | [ab44de46](https://github.com/juv4uk/my-lisp-cyberpunk/commit/ab44de46963c6122eff3089283724b89e3ecc575) |
| [my-lisp-panini](https://github.com/juv4uk/my-lisp-panini) | [e4f30903](https://github.com/juv4uk/my-lisp-panini/commit/e4f30903d8b3d444e8dcf2686b0a268ec919b7d6) |
| [pravda](https://github.com/juv4uk/pravda) | [1b7aca4e](https://github.com/juv4uk/pravda/commit/1b7aca4e0de4c6e12818b6968feadd5ccad2554c) |
| [panca-vac](https://github.com/juv4uk/panca-vac) | [e7c80d57](https://github.com/juv4uk/panca-vac/commit/e7c80d578768df25b348add4e2391b7eca0a7ecd) |
| [vault-semantic-mcp](https://github.com/juv4uk/vault-semantic-mcp) | [effd6878](https://github.com/juv4uk/vault-semantic-mcp/commit/effd6878e3624bff75ffe9fc757bf48e7e92a3b1) |
| [WSM-24](https://github.com/juv4uk/WSM-24) | [abb485b2](https://github.com/juv4uk/WSM-24/commit/abb485b2bd8229dcf3cd71e82158db34285eef21) |
| [chess-lisp-zero](https://github.com/juv4uk/chess-lisp-zero) | [2ec2c694](https://github.com/juv4uk/chess-lisp-zero/commit/2ec2c6940b5f754df0dcef442a95851e130b456f) |
| [radio-log](https://github.com/juv4uk/radio-log) | [a465e3af](https://github.com/juv4uk/radio-log/commit/a465e3af8da8fd2d45c2dd5c0a7b3dff26489771) |
| [ecosystem-observer](https://github.com/juv4uk/ecosystem-observer) | [98449a48](https://github.com/juv4uk/ecosystem-observer/commit/98449a48c9a0182950363d75d833aa2983905927) |
| [sens-futhark](https://github.com/juv4uk/sens-futhark) | [f174308b](https://github.com/juv4uk/sens-futhark/commit/f174308b628698aa6c40db45323fb9360b102c02) |
| [my-idea](https://github.com/juv4uk/my-idea) | [83da64ba](https://github.com/juv4uk/my-idea/commit/83da64baea8026f0fa51d32922baa1e967827a10) |
| [ukrainian-books](https://github.com/juv4uk/ukrainian-books) | [e7ce3f51](https://github.com/juv4uk/ukrainian-books/commit/e7ce3f51d01aa90ea75c5ad2ded2422b7b8396e8) |
| [fallout76-ua](https://github.com/juv4uk/fallout76-ua) | [6073599b](https://github.com/juv4uk/fallout76-ua/commit/6073599b33bc7d771f5992e90ec21066b86847d0) |
| [swift-learning](https://github.com/juv4uk/swift-learning) | [1b849dd1](https://github.com/juv4uk/swift-learning/commit/1b849dd1a64e3e951637aa6f705480fa1fa19033) |
| [wsm](https://github.com/juv4uk/wsm) | [dd58a650](https://github.com/juv4uk/wsm/commit/dd58a6502a66ca7c170a1a5013f1b31b79bbd5c4) |
| [WSM OS Lisp](https://github.com/juv4uk/wsm-os-lisp) | [6b0bb4e9](https://github.com/juv4uk/wsm-os-lisp/commit/6b0bb4e9840da7394244856bd78942bab5ae56d4) |
| [chebupelka](https://github.com/juv4uk/chebupelka) | [afce40bc](https://github.com/juv4uk/chebupelka/commit/afce40bc1dea824d06270e600ab98b42d857248a) |

У цих прикладах пошук знайшов машинні `Co-authored-by`/ `Co-Authored-By` повідомлення. Наведені SHA — репрезентативні записи, не кількість усіх уражених комітів. Окремі репозиторії, зокрема `chebupelka`, є upstream-форками; їхні сторонні людські автори, ліцензії та NOTICE не переписуються. Для `chebupelka` не робиться висновок, що весь вміст належить власнику.

### Додані профілактичні перевірки

У додаткових репозиторіях опубліковано або посилено машинно-атрибуційні workflow:

| Репозиторій | Коміт із перевіркою |
|---|---|
| [pravda](https://github.com/juv4uk/pravda) | [f729bcbd](https://github.com/juv4uk/pravda/commit/f729bcbdf5eb3cd8b554633cc5d65f803539b996) |
| [panca-vac](https://github.com/juv4uk/panca-vac) | [03a8d334](https://github.com/juv4uk/panca-vac/commit/03a8d334a9308782d7a8db20a498e48546c7fd1b) |
| [vault-semantic-mcp](https://github.com/juv4uk/vault-semantic-mcp) | [039b74d4](https://github.com/juv4uk/vault-semantic-mcp/commit/039b74d49eb32edd776a1e23e060b60586b82d2e) |
| [WSM-24](https://github.com/juv4uk/WSM-24) | [03e3e9f2](https://github.com/juv4uk/WSM-24/commit/03e3e9f2b07b799e70de1311c3beb4c3e5295698) |
| [chess-lisp-zero](https://github.com/juv4uk/chess-lisp-zero) | [24dab3e5](https://github.com/juv4uk/chess-lisp-zero/commit/24dab3e5cbb628fae918847e76437c63ade1e238) |
| [radio-log](https://github.com/juv4uk/radio-log) | [75085071](https://github.com/juv4uk/radio-log/commit/75085071cf99696812326e7fc282db23b89129e5) |
| [ecosystem-observer](https://github.com/juv4uk/ecosystem-observer) | [07ee9ed7](https://github.com/juv4uk/ecosystem-observer/commit/07ee9ed7e08dfad29dd89593b4cbc5b9d3d39864) |
| [my-idea](https://github.com/juv4uk/my-idea) | [29f4e820](https://github.com/juv4uk/my-idea/commit/29f4e820d7347aadbed149eaeec2982413d09141) |
| [ukrainian-books](https://github.com/juv4uk/ukrainian-books) | [ccb38e0d](https://github.com/juv4uk/ukrainian-books/commit/ccb38e0d792bb1aef9f11f41b7f0e960fcc0fd35) |
| [fallout76-ua](https://github.com/juv4uk/fallout76-ua) | [6c0020d8](https://github.com/juv4uk/fallout76-ua/commit/6c0020d8236eb4f6bda41124907535473540bc6b) |
| [swift-learning](https://github.com/juv4uk/swift-learning) | [ad357b9d](https://github.com/juv4uk/swift-learning/commit/ad357b9d21f7ca1c07d6392549c0a22aa7824d6b) |
| [wsm](https://github.com/juv4uk/wsm) | [cee63121](https://github.com/juv4uk/wsm/commit/cee6312134c8b6d3a316833608ef3ae2137872a1) |

Також оновлено перевірки для [ecosystem](https://github.com/juv4uk/ecosystem/commit/cfc43eaa8d4a03ad00037f5621d6e9db3b5a6eeb), [spanda](https://github.com/juv4uk/spanda/commit/5b8f5c008520185e60dab4ea4d89df91a1272750), [chess-tauri-zero](https://github.com/juv4uk/chess-tauri-zero/commit/81fbb75de2e1ac5f0e3e2aa5bdfdf21447151f40), [my-lisp-cyberpunk](https://github.com/juv4uk/my-lisp-cyberpunk/commit/61a1d8407d3783e4e3e72de7defe727516bed2ae) і [my-lisp-panini](https://github.com/juv4uk/my-lisp-panini/commit/396e87591dc48eee23a48a7a02cff340eb66edac). Усі ці профілактичні зміни не редагують старі commit objects.

README у виявлених репозиторіях доповнені посиланням на цей реєстр там, де кореневий README існує. Це публічно фіксує відкликання машинної атрибуції, але не замінює фізичного видалення старих trailers.

## Оновлений стан додаткових перевірок і локальних правил · 23.12.2026

Після першої публікації workflow перевірки уточнено: окреме ім'я людини саме по собі не є достатнім доказом машинної ідентичності. Claude розпізнається як інструмент за ознаками Anthropic або назвами моделей; службові `agent`/`bot` — за відомими агентськими іменами, адресами та GitHub bot accounts. Справжні людські Author/Committer і upstream-контриб'ютори не повинні відхилятися лише через іншу людську ідентичність.

Останні SHA уточнених workflow:

| Репозиторій | Останній workflow commit | Останній відомий запуск |
|---|---|---|
| [pravda](https://github.com/juv4uk/pravda) | [105e5549](https://github.com/juv4uk/pravda/commit/105e5549dd3c7fe633e173214ae2a96c75cff55e) | [queued](https://github.com/juv4uk/pravda/actions/runs/51292142257) |
| [panca-vac](https://github.com/juv4uk/panca-vac) | [8fdf4b84](https://github.com/juv4uk/panca-vac/commit/8fdf4b8456f7c8c004b63be068904f3f518657dc) | [queued](https://github.com/juv4uk/panca-vac/actions/runs/51292151346) |
| [vault-semantic-mcp](https://github.com/juv4uk/vault-semantic-mcp) | [3a8a117f](https://github.com/juv4uk/vault-semantic-mcp/commit/3a8a117f391e6f064c79594b925e3e975b3a0f02) | [queued](https://github.com/juv4uk/vault-semantic-mcp/actions/runs/51292161960) |
| [WSM-24](https://github.com/juv4uk/WSM-24) | [4068a547](https://github.com/juv4uk/WSM-24/commit/4068a54769e2ef1296c623fe60d97a8bb3769ded) | [queued](https://github.com/juv4uk/WSM-24/actions/runs/51292170596) |
| [chess-lisp-zero](https://github.com/juv4uk/chess-lisp-zero) | [0b9e414a](https://github.com/juv4uk/chess-lisp-zero/commit/0b9e414a215123f80dd52158a56e6ed2fad1c41e) | [queued](https://github.com/juv4uk/chess-lisp-zero/actions/runs/51292196847) |
| [radio-log](https://github.com/juv4uk/radio-log) | [7b702264](https://github.com/juv4uk/radio-log/commit/7b702264c51ae85b9675352641f0365fdd6c4e15) | [queued](https://github.com/juv4uk/radio-log/actions/runs/51292205671) |
| [ecosystem-observer](https://github.com/juv4uk/ecosystem-observer) | [af8006f3](https://github.com/juv4uk/ecosystem-observer/commit/af8006f304a38a661362dd0613af1460a2138445) | [queued](https://github.com/juv4uk/ecosystem-observer/actions/runs/51292215199) |
| [my-idea](https://github.com/juv4uk/my-idea) | [8b9a8092](https://github.com/juv4uk/my-idea/commit/8b9a8092d6815266e7b3ba52540e86b846d75373) | [queued](https://github.com/juv4uk/my-idea/actions/runs/51292225499) |
| [ukrainian-books](https://github.com/juv4uk/ukrainian-books) | [7389cf68](https://github.com/juv4uk/ukrainian-books/commit/7389cf685be1c23aedd536dfe02e1d3b86aec321) | окремий запуск Authorship integrity не підтверджений у першій сторінці результатів |
| [swift-learning](https://github.com/juv4uk/swift-learning) | [1c92e225](https://github.com/juv4uk/swift-learning/commit/1c92e225b132b1bbf07e10813a14fd42058892e1) | [queued](https://github.com/juv4uk/swift-learning/actions/runs/51292258211) |
| [wsm](https://github.com/juv4uk/wsm) | [ec0bb2d8](https://github.com/juv4uk/wsm/commit/ec0bb2d8afb148a86684746fb1637388fd568a30) | [queued](https://github.com/juv4uk/wsm/actions/runs/51292268523) |
| [chebupelka](https://github.com/juv4uk/chebupelka) | [0057e695](https://github.com/juv4uk/chebupelka/commit/0057e695d7e975db5683a67258c069d191bc9fe2) | [queued](https://github.com/juv4uk/chebupelka/actions/runs/51291758581) |

GitHub API підтвердив для цих уточнених workflow-комітів GitHub Author і Committer login `juv4uk`. Черга Actions не є результатом PASS.

Окремі відхилення від стандартного workflow:
- [fallout76-ua](https://github.com/juv4uk/fallout76-ua) отримав пряму норму в [AGENTS.md](https://github.com/juv4uk/fallout76-ua/blob/main/AGENTS.md) ([коміт](https://github.com/juv4uk/fallout76-ua/commit/9229b80d40c15771956eac22be8413aa59fea5a7)). Одноразова перевірка мала `success`, але сам workflow потім видалено: інструкції цього репозиторію прямо забороняють додавати окремі нові GitHub Actions workflow без дозволу. Правило людського авторства залишено в AGENTS і README.
- [chebupelka](https://github.com/juv4uk/chebupelka) — upstream-форк. Його workflow переведено з вимоги "лише owner login" на перевірку саме машинних ідентичностей, щоб не відхиляти справжніх авторів оригінального проєкту; README уточнено без зміни upstream-авторства, ліцензій чи NOTICE.

Ці зміни не переписують старі SHA. Історичні машинні трейлери й Author/Committer поля досі залишаються в старих commit objects; їхнє фізичне очищення окремо заблоковане вимогою зберегти всі людські метадані та чинною забороною force-push.

## Очищено історію `ecosystem`

23.12.2026, за словом власника, з головної гілки `ecosystem` прибрано підписи машини: 171 рядок співавтора та 123 рядки сесій. Змінилися лише повідомлення комітів; файли, автори й дати ті самі, це звірено двома різними обчисленнями.

Номери комітів `ecosystem` у цьому документі оновлено. Для його головної гілки сказане вище про «старі підписи ще лишаються» більше не чинне. Того самого дня очищено й решту гілок, зокрема стару `main`: відомих підписів машини в них більше немає.

## Очищено історію `pravda` і `cml`

23.12.2026, за словом власника, підписи машини прибрано з гілок `master` у `pravda` (3 коміти) і `cml` (1 коміт). Файли, автори й дати ті самі. Номери комітів `pravda` у цьому документі оновлено.

## Очищено історію `ukrainian-books` і `wsm-graalvm`

23.12.2026, за словом власника, підписи машини прибрано з гілок `main` в `ukrainian-books` і `wsm-graalvm`. Файли, автори й дати ті самі. Номери комітів обох сховищ у цьому документі оновлено.
