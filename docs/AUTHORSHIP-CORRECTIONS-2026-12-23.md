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

У двох репозиторіях є кореневі `.mailmap`:

- [cml/.mailmap](https://github.com/juv4uk/cml/blob/master/.mailmap) зіставляє `wsm agent <agents@wsm.invalid>` і `sens agent <agents@sens.invalid>` з локальною канонічною ідентичністю `juv4uk`.
- [gp107-nvidia-re/.mailmap](https://github.com/juv4uk/gp107-nvidia-re/blob/master/.mailmap) зіставляє `wsm-os-lisp agent <agents@wsm-os-lisp.invalid>` і `gp107-nvidia-re agent <agents@gp107-nvidia-re.invalid>` з локальною канонічною ідентичністю `juv4uk`.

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

## Принцип виправлення

**Машина не має суб'єктності й не може бути автором або співавтором.** AI-модель, агент, компілятор чи інший програмний інструмент є засобом роботи. Його назва в Git trailer `Co-authored-by`, у полі Git Author або Committer не надає йому авторства, частки авторства, прав на твір чи права на визнання співавтором. Авторська робота, створена власником, належить авторові AHAPXICT; Git-коміти від його імені створюються через GitHub-ідентичність `juv4uk`. Сторонні людські автори й upstream-метадані залишаються недоторканими.

## Посилення запобіжників після додаткового наказу · 23.12.2026

У шести репозиторіях із раніше задокументованими машинними trailers оновлено `.github/workflows/human-authorship-guard.yml`. Перевірка для нових push і pull request тепер додатково розпізнає Junie, OpenCode, Windsurf, Codeium, Devin, Aider, Cline, Roo Code, Sourcegraph Cody, Tabnine, Amazon Q, DeepSeek, Qwen, Mistral та Grok у Author/Committer і `Co-authored-by`:

- [wsm-lazarus](https://github.com/juv4uk/wsm-lazarus/commit/ce1c8ed45928d331e7bfb4902d40069195579e68)
- [wsm-graalvm](https://github.com/juv4uk/wsm-graalvm/commit/b35e2613d561e3d151c75a8e0dd312003d070b73)
- [wsm-my-lisp](https://github.com/juv4uk/wsm-my-lisp/commit/8db69a62f7c0398e69437fb7e5c53c81da64bc55)
- [wsm-target-contract](https://github.com/juv4uk/wsm-target-contract/commit/db4b6d5d05028299114dc00b9d10d15d339a988d)
- [wsm-cuda](https://github.com/juv4uk/wsm-cuda/commit/117e81edb740c831fa4173edec5dc1d4adc78004)
- [laya-real-world-validation](https://github.com/juv4uk/laya-real-world-validation/commit/40916b7f9cd83f9d202e705191a45af1b5145304)

GitHub API підтвердив, що Author і Committer усіх шести нових комітів належать акаунту `juv4uk`. Автоматичні push-перевірки для цих SHA створено; на момент перевірки вони ще мали стани `queued` або `pending`, тому результат PASS не заявляється.

## Статус корекції історії

**Поточний стан: BLOCKED — історичні машинні trailers фізично залишаються в commit messages.** Цей реєстр і посилання з README виправляють публічне пояснення, але не стирають старі рядки `Co-authored-by`. GitHub документує саме ці trailers як механізм атрибуції кількох авторів ([GitHub Docs](https://docs.github.com/en/pull-requests/how-tos/commit-changes/creating-a-commit-with-multiple-authors)); доки текст не переписаний, GitHub може показувати машину як co-author.

Фізичне вилучення потребує побудови нових commit objects для уражених комітів і всіх їхніх нащадків, з незмінними tree, parent relationships, первісними датами та справжніми людськими Author/Committer. Доступний GitHub create-commit механізм не приймає поля Author/Committer, потрібні для точного збереження початкових людських метаданих. Переміщення основної гілки на переписаний ланцюг було б non-fast-forward і потребувало б force update. Чинна політика власника забороняє force-push та обхід branch protection. Тому я не створював підміну історії з втратою людського авторства, дат чи provenance і не переміщував refs.

Коригувальний реєстр не є остаточним очищенням. Наявні `.mailmap` нормалізують лише локальний Git-показ Author/Committer; GitHub UI їх ігнорує, а message trailers не змінюються. Точні приклади й кількості наведено вище; повний перепис без втрати метаданих наразі не має дозволеного шляху публікації.

Отже, до завершення окремої безпечної процедури старі машинні поля залишаються порушенням власної політики атрибуції, а не визнаним авторством машини. Авторське ім'я у творах — AHAPXICT; нові Git-коміти мають належати акаунту власника `juv4uk`, без машинних `Co-authored-by`, `Generated-by` та agent Author/Committer identity.
