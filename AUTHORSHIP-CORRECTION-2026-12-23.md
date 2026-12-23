# Виправлення хибної атрибуції машин як авторів і співавторів

**Дата аудиту:** 2026-12-23  
**Власник авторських репозиторіїв:** AHAPXICT (`juv4uk` у GitHub/Git)  
**Підстава:** пряма вказівка власника та чинна [політика авторства](LICENSING-POLICY.md), §5–6.1.

## Рішення власника

Автором авторської роботи є людина. Машина, мовна модель, програмний агент, CI-бот або інший інструмент не має суб'єктності й не може бути автором чи співавтором. Інструмент може бути засобом виконання доручення, але його назва не вноситься до Git Author, Git Committer, `Co-authored-by`, `Generated-by`, copyright чи інших полів авторської атрибуції.

У межах авторських робіт власника автор — AHAPXICT. Справжніх людських upstream-контриб'юторів та їхні права не підміняти й не переписувати. Саме володіння репозиторієм не робить чужий твір авторською роботою власника.

## Результат вибіркового аудиту

Перший зріз охопив 1 336 найновіших комітів у 14 репозиторіях: у ньому знайдено 158 машинних `Co-authored-by` комітів, 34 bot Author-поля та 10 agent-псевдонімів. Після цього виконано точний пошук GitHub commit index за запитом `"Co-authored-by" Claude` у 15 репозиторіях: **428 результатів**. У `juv4uk/sens` пошук повернув граничні 100 результатів, тому 428 — нижня межа; старіші збіги можуть існувати. Перший список SHA нижче зберігає знахідки першого зрізу, а розподіл розширеного пошуку наведено далі.

Це мінімальний підтверджений зріз, а не повний аудит усієї історії, усіх гілок, тегів і PR refs. SHA нижче зафіксовані для відтворюваної перевірки. Коміти з реальними людськими авторами не включено до списку хибної атрибуції.

### Хибні `Co-authored-by` trailer-и

#### [juv4uk/sens-futhark](https://github.com/juv4uk/sens-futhark)

Зріз: 100 комітів; tip першого запису вибірки: `d593fcf1c2b48de2f4cbac55433a5bbc8757f5a6`; хибних машинних trailer-ів: **9**.

- [`f174308b628698aa6c40db45323fb9360b102c02`](https://github.com/juv4uk/sens-futhark/commit/f174308b628698aa6c40db45323fb9360b102c02) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`215c7033aa79eb494c395c5456f10a77656209e3`](https://github.com/juv4uk/sens-futhark/commit/215c7033aa79eb494c395c5456f10a77656209e3) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`05e4b76ef4948ee409a1c0c16e84810031f2c554`](https://github.com/juv4uk/sens-futhark/commit/05e4b76ef4948ee409a1c0c16e84810031f2c554) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`fce8a07f9104698d108661adec3958bbfac853fa`](https://github.com/juv4uk/sens-futhark/commit/fce8a07f9104698d108661adec3958bbfac853fa) — Merge pull request #120 from juv4uk/ci/parity-probe-formats; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`d855e2f95d4145dbf49e8fa1e87e42908cd254c9`](https://github.com/juv4uk/sens-futhark/commit/d855e2f95d4145dbf49e8fa1e87e42908cd254c9) — ci: update the GPU parity script copy to accept the host-contract probe output; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`4d2313ad86375a3a847bbb1e24ae9ed9596ddaa0`](https://github.com/juv4uk/sens-futhark/commit/4d2313ad86375a3a847bbb1e24ae9ed9596ddaa0) — Merge pull request #119 from juv4uk/docs/gpu-runner-audit; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`79f4e12f15104dd9d566ff43e6df1129b2364972`](https://github.com/juv4uk/sens-futhark/commit/79f4e12f15104dd9d566ff43e6df1129b2364972) — docs: GPU runner audit 2026-10-06 (two passes, live host state, status after changes); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`b7a95a968a09aba61dc22acdbed10e91571e28fc`](https://github.com/juv4uk/sens-futhark/commit/b7a95a968a09aba61dc22acdbed10e91571e28fc) — Merge pull request #118 from juv4uk/ci/gpu-worker-parity; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`71943726daf81e12b98e657bca35183550e30ec2`](https://github.com/juv4uk/sens-futhark/commit/71943726daf81e12b98e657bca35183550e30ec2) — ci: verify the shared CUDA worker with a CPU-reference parity step; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`

#### [juv4uk/chess-lisp-zero](https://github.com/juv4uk/chess-lisp-zero)

Зріз: 100 комітів; tip першого запису вибірки: `8c5b1edac8fe292297434b94fd8ed4756b930a9c`; хибних машинних trailer-ів: **9**.

- [`2ec2c6940b5f754df0dcef442a95851e130b456f`](https://github.com/juv4uk/chess-lisp-zero/commit/2ec2c6940b5f754df0dcef442a95851e130b456f) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`728b88a6f0f5619ca579035125cfcb55f733f0d2`](https://github.com/juv4uk/chess-lisp-zero/commit/728b88a6f0f5619ca579035125cfcb55f733f0d2) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`5d9e42f3b258ab37accd8aebf53bebbbbd43947b`](https://github.com/juv4uk/chess-lisp-zero/commit/5d9e42f3b258ab37accd8aebf53bebbbbd43947b) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`88721722670fc083ec487f2e0b6c4466fa90cbcb`](https://github.com/juv4uk/chess-lisp-zero/commit/88721722670fc083ec487f2e0b6c4466fa90cbcb) — docs+test: add FPGA kernel selection design and material eval test; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`b0c28a13263579fe4aa4c6ba4e0e22f1a7cd39a6`](https://github.com/juv4uk/chess-lisp-zero/commit/b0c28a13263579fe4aa4c6ba4e0e22f1a7cd39a6) — fix(linguist): revert Lisp alias back to Common-Lisp canonical name; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`2f40409e2f16e7fcdbc1b0688dc1bc7ba0a81b50`](https://github.com/juv4uk/chess-lisp-zero/commit/2f40409e2f16e7fcdbc1b0688dc1bc7ba0a81b50) — tasks.my: fix 12 corrupted entries from the automated done-flag reset; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`2ecec0fbb7b211b3d431a14a85545bb0c44f72e1`](https://github.com/juv4uk/chess-lisp-zero/commit/2ecec0fbb7b211b3d431a14a85545bb0c44f72e1) — puct: finish prajna's module split -- fix my-lisp constructs that don't exist, backup negation bug, unclosed loader; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`6657e89dcb46356e26a86d9b3929cb7b2f6f7290`](https://github.com/juv4uk/chess-lisp-zero/commit/6657e89dcb46356e26a86d9b3929cb7b2f6f7290) — AGENTS.md: add primary agent-collaboration discipline; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`10a775a4d18e83eed8959859a74fffde6df7f74a`](https://github.com/juv4uk/chess-lisp-zero/commit/10a775a4d18e83eed8959859a74fffde6df7f74a) — docs: update ecosystem/docs/ references after ecosystem docs reorg; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/chess-tauri-zero](https://github.com/juv4uk/chess-tauri-zero)

Зріз: 100 комітів; tip першого запису вибірки: `f0151c5899b326f2aecc6cfa1c19f362def6bf18`; хибних машинних trailer-ів: **10**.

- [`f86408073c495ea7200d6d1df8ca4eec46104dcd`](https://github.com/juv4uk/chess-tauri-zero/commit/f86408073c495ea7200d6d1df8ca4eec46104dcd) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`cc8875307c6d2195aa4048545f1327fa011d6277`](https://github.com/juv4uk/chess-tauri-zero/commit/cc8875307c6d2195aa4048545f1327fa011d6277) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`f5298425c9a782aac40af4ba578bc198467ccd81`](https://github.com/juv4uk/chess-tauri-zero/commit/f5298425c9a782aac40af4ba578bc198467ccd81) — fix(linguist): revert Lisp alias back to Common-Lisp canonical name; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`d66b887cc08b1f4dae9569a7d522271cb5611479`](https://github.com/juv4uk/chess-tauri-zero/commit/d66b887cc08b1f4dae9569a7d522271cb5611479) — tasks: reset task completion state for full ecosystem revision pass; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`aee7e55119e0e507a342a0003f995f08189d5999`](https://github.com/juv4uk/chess-tauri-zero/commit/aee7e55119e0e507a342a0003f995f08189d5999) — tasks: add tasks.my with first grounded task; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`cd3eab18cfe529d9c31d37ceae425fe891385792`](https://github.com/juv4uk/chess-tauri-zero/commit/cd3eab18cfe529d9c31d37ceae425fe891385792) — AGENTS.md: add primary agent-collaboration discipline; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`7b084a3f2b5b0ad20a88ab07447f9be4db7d170a`](https://github.com/juv4uk/chess-tauri-zero/commit/7b084a3f2b5b0ad20a88ab07447f9be4db7d170a) — chore(gpu): split torch/CUDA pin by OS -- Windows stays cu118, Linux/WSL moves to cu126; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`b4400d75bf911552c234c4ab5ba2889a790796fe`](https://github.com/juv4uk/chess-tauri-zero/commit/b4400d75bf911552c234c4ab5ba2889a790796fe) — chore(gpu): move fresh-clone torch pin from cu126 to cu118; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`7ace0bbed8d419abf009b17b3adabdf6e3f81173`](https://github.com/juv4uk/chess-tauri-zero/commit/7ace0bbed8d419abf009b17b3adabdf6e3f81173) — fix: inactivity-based engine timeout, and CUDA never actually used; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`88a5ed1f84aa6b1d50fb8a2526cda9f2256feb74`](https://github.com/juv4uk/chess-tauri-zero/commit/88a5ed1f84aa6b1d50fb8a2526cda9f2256feb74) — fix(ci): publish bare-named sidecar files, the real fix for os error 2; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/WSM-24](https://github.com/juv4uk/WSM-24)

Зріз: 68 комітів; tip першого запису вибірки: `85f34d661f7d2afdc698e9b39c61cda011836bc7`; хибних машинних trailer-ів: **10**.

- [`abb485b2bd8229dcf3cd71e82158db34285eef21`](https://github.com/juv4uk/WSM-24/commit/abb485b2bd8229dcf3cd71e82158db34285eef21) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`d0445e2d037ce79c10e8a2078f651661dd55bd1f`](https://github.com/juv4uk/WSM-24/commit/d0445e2d037ce79c10e8a2078f651661dd55bd1f) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`eff7c85204cf950611fbc00f57e4394e6d9b6780`](https://github.com/juv4uk/WSM-24/commit/eff7c85204cf950611fbc00f57e4394e6d9b6780) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`96180d2d2a48a8ec484b0a9e30add6d4649457ea`](https://github.com/juv4uk/WSM-24/commit/96180d2d2a48a8ec484b0a9e30add6d4649457ea) — fix(linguist): revert Lisp alias back to Common-Lisp canonical name; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`cb80e7e5ce4a56a727f873cec7874edfb8b6d108`](https://github.com/juv4uk/WSM-24/commit/cb80e7e5ce4a56a727f873cec7874edfb8b6d108) — tasks: reset task completion state for full ecosystem revision pass; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`50336d04afda37d968498d3ca97e4344b2bfa333`](https://github.com/juv4uk/WSM-24/commit/50336d04afda37d968498d3ca97e4344b2bfa333) — tasks: add tasks.my with first grounded task; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`839138faba4d154ace23a2d31981a0957b4dd880`](https://github.com/juv4uk/WSM-24/commit/839138faba4d154ace23a2d31981a0957b4dd880) — AGENTS.md: add primary agent-collaboration discipline; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`ef69b2c04fbf9e73136d88ea0178e4c997df575e`](https://github.com/juv4uk/WSM-24/commit/ef69b2c04fbf9e73136d88ea0178e4c997df575e) — docs: update ecosystem/docs/ references after ecosystem docs reorg; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`972360d6ff6b0e2663d1f442060b66605f0847b5`](https://github.com/juv4uk/WSM-24/commit/972360d6ff6b0e2663d1f442060b66605f0847b5) — fix(docs): AGENTS.md pointed to stale AGENT-GUARD-M0 status (PROPOSED); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`a95e540e8e6793b7ab1cf261d83349e8b9a787c0`](https://github.com/juv4uk/WSM-24/commit/a95e540e8e6793b7ab1cf261d83349e8b9a787c0) — docs: audit note — AGENTS.md points to stale AGENT-GUARD-M0 status; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/my-lisp-cyberpunk](https://github.com/juv4uk/my-lisp-cyberpunk)

Зріз: 100 комітів; tip першого запису вибірки: `0cf33692cfbe1b299f2b0d97f116ad1a0de9ab6f`; хибних машинних trailer-ів: **5**.

- [`ab44de46963c6122eff3089283724b89e3ecc575`](https://github.com/juv4uk/my-lisp-cyberpunk/commit/ab44de46963c6122eff3089283724b89e3ecc575) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`1751a346a7bc2c60ed82e636a7561fe14ad91270`](https://github.com/juv4uk/my-lisp-cyberpunk/commit/1751a346a7bc2c60ed82e636a7561fe14ad91270) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`0f4239824b00a056cee50a56c131575d7dbbc9c0`](https://github.com/juv4uk/my-lisp-cyberpunk/commit/0f4239824b00a056cee50a56c131575d7dbbc9c0) — feat: interactive terminal client for the in-process bridge REPL; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`ec8074c9a883ee4a4bb152ad3c7e1751e8c2fdf0`](https://github.com/juv4uk/my-lisp-cyberpunk/commit/ec8074c9a883ee4a4bb152ad3c7e1751e8c2fdf0) — docs: live evidence -- canonical Lisp REPL confirmed inside the game process; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`682443b48a402d19c48a65c2aac924587fb03958`](https://github.com/juv4uk/my-lisp-cyberpunk/commit/682443b48a402d19c48a65c2aac924587fb03958) — fix: version.dll alone is not a forbidden #19 boundary violation; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/wsm](https://github.com/juv4uk/wsm)

Зріз: 100 комітів; tip першого запису вибірки: `b92fa4189cb3f3ac52b3db6ec866a00767d96c37`; хибних машинних trailer-ів: **47**.

- [`dd58a6502a66ca7c170a1a5013f1b31b79bbd5c4`](https://github.com/juv4uk/wsm/commit/dd58a6502a66ca7c170a1a5013f1b31b79bbd5c4) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`cc522f5db8e2126b312bd6b7aa07d670b7c9f596`](https://github.com/juv4uk/wsm/commit/cc522f5db8e2126b312bd6b7aa07d670b7c9f596) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`247c0d575bf7e65475b1cb38d970f7f3f125be09`](https://github.com/juv4uk/wsm/commit/247c0d575bf7e65475b1cb38d970f7f3f125be09) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`377fd2a410ef51903ea95605001fa366fc424d04`](https://github.com/juv4uk/wsm/commit/377fd2a410ef51903ea95605001fa366fc424d04) — fix(linguist): revert Lisp alias back to Common-Lisp canonical name; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`cd8624c32ee34875bb1f096b6d8baf37af3327d2`](https://github.com/juv4uk/wsm/commit/cd8624c32ee34875bb1f096b6d8baf37af3327d2) — tasks.my: fix missing closing paren (unclosed-list, verified via my-lisp --oracle-check); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`395d5377ab882b586ea3bab43c6b0fc22cfdf450`](https://github.com/juv4uk/wsm/commit/395d5377ab882b586ea3bab43c6b0fc22cfdf450) — tasks: reset task completion state for full ecosystem revision pass; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`b54fa35096b1b955f62f93a955b9473e60c70714`](https://github.com/juv4uk/wsm/commit/b54fa35096b1b955f62f93a955b9473e60c70714) — tasks: add tasks.my with first grounded task; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`ed2e686005156634642b743610c539e0b32d4071`](https://github.com/juv4uk/wsm/commit/ed2e686005156634642b743610c539e0b32d4071) — AGENTS.md: add primary agent-collaboration discipline; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`88c3610d82ffa41613ffe4cf071ac7c009cec941`](https://github.com/juv4uk/wsm/commit/88c3610d82ffa41613ffe4cf071ac7c009cec941) — research: LIVE/PHYSICAL is no longer '?' -- update from the owner's real probe run; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`1ad95b8c4ac6b477cad10e0e750a5ca1cfa72a54`](https://github.com/juv4uk/wsm/commit/1ad95b8c4ac6b477cad10e0e750a5ca1cfa72a54) — research: attack extraction itself, not just the target -- and confirm empirically; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`7c8f2978d9b38e11bde6ffd16f65c6541861413e`](https://github.com/juv4uk/wsm/commit/7c8f2978d9b38e11bde6ffd16f65c6541861413e) — research: () not-void principle, and three rounds on hardware-native e/constants; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`ddbf68638d5e4e9664c4df8f34bfe54a6e7f2b96`](https://github.com/juv4uk/wsm/commit/ddbf68638d5e4e9664c4df8f34bfe54a6e7f2b96) — docs: the-observer-gap.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`ec541c55fcbeaca85da0b3f5dbfaf851ab6f494e`](https://github.com/juv4uk/wsm/commit/ec541c55fcbeaca85da0b3f5dbfaf851ab6f494e) — docs: physical-constants-as-given.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`7b9b08c77eb315fc4b9dfacbc89d86c009b8034c`](https://github.com/juv4uk/wsm/commit/7b9b08c77eb315fc4b9dfacbc89d86c009b8034c) — docs: distinction-attacked.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`594ca32cedef594abfebc32d5fc433bedd6c7224`](https://github.com/juv4uk/wsm/commit/594ca32cedef594abfebc32d5fc433bedd6c7224) — docs: provenance-foundation.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`e70ca8b913ac6bf66a333fb37e891e4f0a89cc61`](https://github.com/juv4uk/wsm/commit/e70ca8b913ac6bf66a333fb37e891e4f0a89cc61) — docs: hypothesis-a-repetition.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`d8c47fbae7798d0823558dfcc2002be922a34160`](https://github.com/juv4uk/wsm/commit/d8c47fbae7798d0823558dfcc2002be922a34160) — docs: hardware-native-constants.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`8ce7c3c66d57b7a3c8d4f64551454782cc34d4ce`](https://github.com/juv4uk/wsm/commit/8ce7c3c66d57b7a3c8d4f64551454782cc34d4ce) — docs: three-relations-formalized.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`1945e23d3ae6fbd1efd9ad660730b0194947af41`](https://github.com/juv4uk/wsm/commit/1945e23d3ae6fbd1efd9ad660730b0194947af41) — docs: first-step-candidate.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`add0988c01f022389e192b8f17a19566468ccea6`](https://github.com/juv4uk/wsm/commit/add0988c01f022389e192b8f17a19566468ccea6) — docs: top-down-from-mathematics.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`225f5789578c83b280d56a01bca9620db8df7e77`](https://github.com/juv4uk/wsm/commit/225f5789578c83b280d56a01bca9620db8df7e77) — docs: handoff-state.md Ukrainian primary; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`364bae2f6977c77e3a817fc41aa0e8052ae0ab8d`](https://github.com/juv4uk/wsm/commit/364bae2f6977c77e3a817fc41aa0e8052ae0ab8d) — docs: Ukrainian primary, English secondary (owner's standing correction); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`bef1aa973ce8f949e98e4b2d1196619aaaacdb38`](https://github.com/juv4uk/wsm/commit/bef1aa973ce8f949e98e4b2d1196619aaaacdb38) — research: entropy-source-probe built and run for real, not left as talk; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`a27b92712bce24475546a73ab29c00e8aa06e73f`](https://github.com/juv4uk/wsm/commit/a27b92712bce24475546a73ab29c00e8aa06e73f) — research: hardware-native constant discovery -- real physics, real notation trap, structural attack; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`d78939fd918f7ad4ac2f3292dd7f5a857eb89ce6`](https://github.com/juv4uk/wsm/commit/d78939fd918f7ad4ac2f3292dd7f5a857eb89ce6) — research: physical constants revisited -- stronger external check, not a foundation shortcut; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`87f2b386e52e20cb510baa61f60381c33962c298`](https://github.com/juv4uk/wsm/commit/87f2b386e52e20cb510baa61f60381c33962c298) — research: what if the external observer is dishonest -- named, not solved; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`f7a0b4221c21c8231c9327c2e5107a246e51b792`](https://github.com/juv4uk/wsm/commit/f7a0b4221c21c8231c9327c2e5107a246e51b792) — research: content-verification vs channel-verification, self-demonstrated live; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`238bb0ba808191ac59ac93068c4d49a577b77929`](https://github.com/juv4uk/wsm/commit/238bb0ba808191ac59ac93068c4d49a577b77929) — research: DECIDED -- plural internal (generation), singular external (verification); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`7a35c4f46172071e58f89b3c7750ad319b8cd46a`](https://github.com/juv4uk/wsm/commit/7a35c4f46172071e58f89b3c7750ad319b8cd46a) — research: internal observer proposal flagged as tension with Round 1 ruling, split into two questions; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`329be227498d3f27293355b3047f53295920ce19`](https://github.com/juv4uk/wsm/commit/329be227498d3f27293355b3047f53295920ce19) — research: PERSONHOOD attacked (heavier, not lighter); independence, not personhood, may be the real requirement; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`4bd012bf09bb7bbceb08434023b10a0233973b98`](https://github.com/juv4uk/wsm/commit/4bd012bf09bb7bbceb08434023b10a0233973b98) — research: DECIDED -- external observer, always ("пастка ілюзії"); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`04496eb4c9d02414c5b1f565ff6f703034603acd`](https://github.com/juv4uk/wsm/commit/04496eb4c9d02414c5b1f565ff6f703034603acd) — research: the observer gap -- every prior round assumed a checker, unnamed; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`1e7545cb57c15f217a055e2d0cd106c66cf2feae`](https://github.com/juv4uk/wsm/commit/1e7545cb57c15f217a055e2d0cd106c66cf2feae) — research: top-down from mathematics converges on the same wall; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`c2973a4dad75478d6d761fe6bd4d92cd59766564`](https://github.com/juv4uk/wsm/commit/c2973a4dad75478d6d761fe6bd4d92cd59766564) — research: close the voltage-comparator lead on Path B (GPT-5.6 Sol); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`cd7857369a098e82c009adca60c8e001e33235cd`](https://github.com/juv4uk/wsm/commit/cd7857369a098e82c009adca60c8e001e33235cd) — research: correct attribution -- GPT-5.6 Sol self-identified, fix provenance; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`506e0bcee56681126f5037e86150bb4ec8b7dc4b`](https://github.com/juv4uk/wsm/commit/506e0bcee56681126f5037e86150bb4ec8b7dc4b) — research: Path B (observation of reality) attacked -- superset of Path A, not cheaper; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`9d80c8bffb4cd13e70443a69624e8796e64fb3ff`](https://github.com/juv4uk/wsm/commit/9d80c8bffb4cd13e70443a69624e8796e64fb3ff) — research: can part of the foundation be a physical GIVEN, not derived?; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`0907d55e13e755b4729ec901d7564b79ca7919fa`](https://github.com/juv4uk/wsm/commit/0907d55e13e755b4729ec901d7564b79ca7919fa) — research: formalize requires/equivalent/co-primitive, confirm the cycle is real; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`312f8e6cbf1f2909739d41e9fc75d18773f81c84`](https://github.com/juv4uk/wsm/commit/312f8e6cbf1f2909739d41e9fc75d18773f81c84) — research: DISTINCTION attacked, breaks on plurality; possible circularity found; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`281eb05987d7ad9ad4b7f178a7402806793e54f8`](https://github.com/juv4uk/wsm/commit/281eb05987d7ad9ad4b7f178a7402806793e54f8) — research: reframe -- provenance boundary, not free derivation; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`875aa9b9d6e52d757f55f4f8102d62d706fc2d02`](https://github.com/juv4uk/wsm/commit/875aa9b9d6e52d757f55f4f8102d62d706fc2d02) — research: BRANCH attacked too, neither candidate survives, deeper open question found; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`42ad22de35ab767dc5b3053b9ea103e2566c0488`](https://github.com/juv4uk/wsm/commit/42ad22de35ab767dc5b3053b9ea103e2566c0488) — research: Hypothesis A (repetition) proposed and attacked; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`5f030918e9d935b45442978dca35770ebf77d8ea`](https://github.com/juv4uk/wsm/commit/5f030918e9d935b45442978dca35770ebf77d8ea) — research: first proposal for the () -> mathematics step, unvalidated; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`94b2599d793eceeb6440c5dad5b6ed449f687cfe`](https://github.com/juv4uk/wsm/commit/94b2599d793eceeb6440c5dad5b6ed449f687cfe) — research: trim to conclusions only, per the owner's own review; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`daad8e081616b047ec03b26978c3046f010d7c3d`](https://github.com/juv4uk/wsm/commit/daad8e081616b047ec03b26978c3046f010d7c3d) — research: step 10 done, plus two general laws this pass earned; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`9fe9ab5223e18537d8a2a1dc0dca1c2532a75163`](https://github.com/juv4uk/wsm/commit/9fe9ab5223e18537d8a2a1dc0dca1c2532a75163) — research: step 9 (live UEFI probe) is now real, not a sketch; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`efacda462796be93e83c32a5a3019d63620236c0`](https://github.com/juv4uk/wsm/commit/efacda462796be93e83c32a5a3019d63620236c0) — research: update handoff-state.md -- microcode divergence now confirmed both sides; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/wsm-graalvm](https://github.com/juv4uk/wsm-graalvm)

Зріз: 100 комітів; tip першого запису вибірки: `075b1161843a7448da73587641abb2924cfb00b6`; хибних машинних trailer-ів: **5**.

- [`6fe586d2ee2b4d03da4643e2073dc6a45b6bb84e`](https://github.com/juv4uk/wsm-graalvm/commit/6fe586d2ee2b4d03da4643e2073dc6a45b6bb84e) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`e48129d6e780d629b06797c8e89a2e674fce5bc9`](https://github.com/juv4uk/wsm-graalvm/commit/e48129d6e780d629b06797c8e89a2e674fce5bc9) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`eec52ea76006e06a99bdaebaf6cab0fcbbcf4371`](https://github.com/juv4uk/wsm-graalvm/commit/eec52ea76006e06a99bdaebaf6cab0fcbbcf4371) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`a23ab88b9e5a4ea698696a0bb8ad7c0f132bac33`](https://github.com/juv4uk/wsm-graalvm/commit/a23ab88b9e5a4ea698696a0bb8ad7c0f132bac33) — ci: update the GPU parity script copy to accept the host-contract probe output (#293); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`c879d6f705327307b8e026af285de5d3cf38bc2a`](https://github.com/juv4uk/wsm-graalvm/commit/c879d6f705327307b8e026af285de5d3cf38bc2a) — ci: add real GPU parity check for this repo's runner (#292); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`

#### [juv4uk/wsm-my-lisp](https://github.com/juv4uk/wsm-my-lisp)

Зріз: 100 комітів; tip першого запису вибірки: `4cf56c03e96c913bb561c8b58ffba77ea2118829`; хибних машинних trailer-ів: **4**.

- [`1a7d0ce162039a8a64cd6e430069c31618dd779d`](https://github.com/juv4uk/wsm-my-lisp/commit/1a7d0ce162039a8a64cd6e430069c31618dd779d) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`4e1d9d6965beb3de49174262227d6168af0805d1`](https://github.com/juv4uk/wsm-my-lisp/commit/4e1d9d6965beb3de49174262227d6168af0805d1) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`59890468ed22acd78a427e559eb73d39803e589f`](https://github.com/juv4uk/wsm-my-lisp/commit/59890468ed22acd78a427e559eb73d39803e589f) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`907b9bbb6d2f50b56c1675984067712601cf55f1`](https://github.com/juv4uk/wsm-my-lisp/commit/907b9bbb6d2f50b56c1675984067712601cf55f1) — fix(#49): SID8-ONLY — canon-function-table.md ids as bare 8-bit tokens; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/wsm-target-contract](https://github.com/juv4uk/wsm-target-contract)

Зріз: 100 комітів; tip першого запису вибірки: `4494468f4ded1b22bcb92eb7773ce1e69086b341`; хибних машинних trailer-ів: **10**.

- [`321264f2f915d82c34f7e17e0e9ad96539b5734e`](https://github.com/juv4uk/wsm-target-contract/commit/321264f2f915d82c34f7e17e0e9ad96539b5734e) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`6cb97642c6792a2d743b878c4892c3d37cfea310`](https://github.com/juv4uk/wsm-target-contract/commit/6cb97642c6792a2d743b878c4892c3d37cfea310) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`16cde11f39c6bd7e285a863255b141e06ea7e627`](https://github.com/juv4uk/wsm-target-contract/commit/16cde11f39c6bd7e285a863255b141e06ea7e627) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`56095b5a51e18c0e69fc17550787c7f1e3359ed3`](https://github.com/juv4uk/wsm-target-contract/commit/56095b5a51e18c0e69fc17550787c7f1e3359ed3) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`c83f58338bae197d6d61e889699dffaee35021da`](https://github.com/juv4uk/wsm-target-contract/commit/c83f58338bae197d6d61e889699dffaee35021da) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`c2fc63f97cdede5700c3537d4ce8b28e9b2869b1`](https://github.com/juv4uk/wsm-target-contract/commit/c2fc63f97cdede5700c3537d4ce8b28e9b2869b1) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`5a2e3a6dd469813da565ad7006ebde4b68330aa9`](https://github.com/juv4uk/wsm-target-contract/commit/5a2e3a6dd469813da565ad7006ebde4b68330aa9) — chore: логотип «Вишня на торті» у README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`1e820121682ec92e341bb7c3e5cf1ef58789ded1`](https://github.com/juv4uk/wsm-target-contract/commit/1e820121682ec92e341bb7c3e5cf1ef58789ded1) — chore: логотип «Вишня на торті» у README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`9f502f0924ee4b7f251f5f9cfbb77b4593075007`](https://github.com/juv4uk/wsm-target-contract/commit/9f502f0924ee4b7f251f5f9cfbb77b4593075007) — Ratify game-engine handle as a Boxed kind, not a new Capability (contract v4); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`809225e141928b3645a527c0b69d84e3a757e6a3`](https://github.com/juv4uk/wsm-target-contract/commit/809225e141928b3645a527c0b69d84e3a757e6a3) — Ratify Tag::Boxed=7 as canonical machine ABI (contract v3); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/wsm-cuda](https://github.com/juv4uk/wsm-cuda)

Зріз: 68 комітів; tip першого запису вибірки: `6d2aaaf17da5faf405542607b9b0abffe26e2316`; хибних машинних trailer-ів: **10**.

- [`176a6dad5825077dca77b5a6396321e5310d42f5`](https://github.com/juv4uk/wsm-cuda/commit/176a6dad5825077dca77b5a6396321e5310d42f5) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`92e3712d5f32fb6d705344ae314c4c7038819800`](https://github.com/juv4uk/wsm-cuda/commit/92e3712d5f32fb6d705344ae314c4c7038819800) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`1d1ac974451a9330b06fa67231fa7599ac94436c`](https://github.com/juv4uk/wsm-cuda/commit/1d1ac974451a9330b06fa67231fa7599ac94436c) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`02777b81bbc7f2585c7b2b8fe79cac78ad3b4580`](https://github.com/juv4uk/wsm-cuda/commit/02777b81bbc7f2585c7b2b8fe79cac78ad3b4580) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`293e4ecbed087028fd355ecf78c95f2a61b383b1`](https://github.com/juv4uk/wsm-cuda/commit/293e4ecbed087028fd355ecf78c95f2a61b383b1) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`dac961e6b90e9272fd617230057153a0dd1f82ad`](https://github.com/juv4uk/wsm-cuda/commit/dac961e6b90e9272fd617230057153a0dd1f82ad) — fix(linguist): revert Lisp alias back to Common-Lisp canonical name; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`689568ef270c4f6680325353e71752deca46ed89`](https://github.com/juv4uk/wsm-cuda/commit/689568ef270c4f6680325353e71752deca46ed89) — tasks: add BILINGUAL-DOCUMENTATION-AUDIT (2026-09-08 owner directive, high priority); `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`4987f12547f1e53167aa606af8830d6403fdc6c1`](https://github.com/juv4uk/wsm-cuda/commit/4987f12547f1e53167aa606af8830d6403fdc6c1) — tasks: reset task completion state for full ecosystem revision pass; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`99a9f9eb1dfa4ae2a0bac5216bc21e1712de264d`](https://github.com/juv4uk/wsm-cuda/commit/99a9f9eb1dfa4ae2a0bac5216bc21e1712de264d) — tasks: add tasks.my with first grounded task; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`
- [`87afa57c762ee318e6b30b1743208e7db1c77cb4`](https://github.com/juv4uk/wsm-cuda/commit/87afa57c762ee318e6b30b1743208e7db1c77cb4) — AGENTS.md: add primary agent-collaboration discipline; `Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>`

#### [juv4uk/laya-real-world-validation](https://github.com/juv4uk/laya-real-world-validation)

Зріз: 100 комітів; tip першого запису вибірки: `3ec0a822897c68a13400e3c4702a9359b9fc3397`; хибних машинних trailer-ів: **15**.

- [`35bc75ab46ce55a96e128b1239af902535ad89b5`](https://github.com/juv4uk/laya-real-world-validation/commit/35bc75ab46ce55a96e128b1239af902535ad89b5) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`d8d447d4f30f2f6ef18b69c34d28f0d6750579a2`](https://github.com/juv4uk/laya-real-world-validation/commit/d8d447d4f30f2f6ef18b69c34d28f0d6750579a2) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`5f6da5c039938a5704403b9095c35e9cef11f559`](https://github.com/juv4uk/laya-real-world-validation/commit/5f6da5c039938a5704403b9095c35e9cef11f559) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`92f308cbe0ee5c7ad9510719542d5e80ab752c9e`](https://github.com/juv4uk/laya-real-world-validation/commit/92f308cbe0ee5c7ad9510719542d5e80ab752c9e) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`6b37daf0ed2b614ed07d29d72d11bb7f9253c862`](https://github.com/juv4uk/laya-real-world-validation/commit/6b37daf0ed2b614ed07d29d72d11bb7f9253c862) — fix(tui): вишня по центру над тортом, рівні краї торта; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`2e50356937303d644486f6d91f502b5bb784b7fa`](https://github.com/juv4uk/laya-real-world-validation/commit/2e50356937303d644486f6d91f502b5bb784b7fa) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`6370d0592fbc69aa7f595b708109f8ca8036b13d`](https://github.com/juv4uk/laya-real-world-validation/commit/6370d0592fbc69aa7f595b708109f8ca8036b13d) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`0f374e43f8ac14634b357185b8fe00bcff8621ed`](https://github.com/juv4uk/laya-real-world-validation/commit/0f374e43f8ac14634b357185b8fe00bcff8621ed) — chore: логотип «Вишня на торті» у README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`48602b8e4dda6035d8de99d3efca07e120016464`](https://github.com/juv4uk/laya-real-world-validation/commit/48602b8e4dda6035d8de99d3efca07e120016464) — chore: логотип «Вишня на торті» у README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`6be572067f810184d75273039d0670ef4f8a027f`](https://github.com/juv4uk/laya-real-world-validation/commit/6be572067f810184d75273039d0670ef4f8a027f) — fix(tui): ширина малюнка 31, щоб рядки торта не переносились; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`a2cab986a4eba724bc5f33558af2ae49f1abf7f0`](https://github.com/juv4uk/laya-real-world-validation/commit/a2cab986a4eba724bc5f33558af2ae49f1abf7f0) — revert(tui): лишаю ASCII-вишню, Unicode-версію прибрано (ASCII виглядає краще); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`aaa7996e9f695c497e901c89fbe4c9236a763069`](https://github.com/juv4uk/laya-real-world-validation/commit/aaa7996e9f695c497e901c89fbe4c9236a763069) — feat(tui): Unicode-вишня на торті (напівблоки й затінення), ASCII лишається запасним; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`913887649c11f11d6e4edac7c852fee311a1891d`](https://github.com/juv4uk/laya-real-world-validation/commit/913887649c11f11d6e4edac7c852fee311a1891d) — feat(tui): вишня на торті у вікні «Про програму», вікно збільшено до 30 рядків; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`d5cc6246fa4adab600a05de08c13cd10620a6b00`](https://github.com/juv4uk/laya-real-world-validation/commit/d5cc6246fa4adab600a05de08c13cd10620a6b00) — fix(tui): вільне питання на Ctrl-F3 замість F11 (F11 — повний екран у Windows); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`9d29a386cba4b9165a657d623827261f757e877f`](https://github.com/juv4uk/laya-real-world-validation/commit/9d29a386cba4b9165a657d623827261f757e877f) — feat(tui): показ питання й запиту, вільне питання (F11), виправлено відсотки; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`

#### [juv4uk/wsm-lazarus](https://github.com/juv4uk/wsm-lazarus)

Зріз: 100 комітів; tip першого запису вибірки: `2a1b9508cffa0bba43c66da865dbf1a13d48466b`; хибних машинних trailer-ів: **24**.

- [`d4ff59f8c4c8d4a15a67a5c3cd818e22b0dfa754`](https://github.com/juv4uk/wsm-lazarus/commit/d4ff59f8c4c8d4a15a67a5c3cd818e22b0dfa754) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`ccc68951ed2241c29fd14ea2cd24c9e0c3758d4f`](https://github.com/juv4uk/wsm-lazarus/commit/ccc68951ed2241c29fd14ea2cd24c9e0c3758d4f) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`60d472f019ef4a5123ac663a5c72610019df783f`](https://github.com/juv4uk/wsm-lazarus/commit/60d472f019ef4a5123ac663a5c72610019df783f) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`3bcea0c89575f4490ce81d157c1a5034a95f7902`](https://github.com/juv4uk/wsm-lazarus/commit/3bcea0c89575f4490ce81d157c1a5034a95f7902) — chore: вирівняно ASCII-логотип у README (без сірого фону); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`133cc1d3e8ade3d80019aab03e16225c71ff903c`](https://github.com/juv4uk/wsm-lazarus/commit/133cc1d3e8ade3d80019aab03e16225c71ff903c) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`066861a08ceac4245df5671e0aff185b431e4fd5`](https://github.com/juv4uk/wsm-lazarus/commit/066861a08ceac4245df5671e0aff185b431e4fd5) — chore: ASCII-логотип «Вишня на торті» нагорі README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`3766507c5c2c11e044fce5553b53e85b51ee5351`](https://github.com/juv4uk/wsm-lazarus/commit/3766507c5c2c11e044fce5553b53e85b51ee5351) — chore: логотип «Вишня на торті» у README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`5a80c86d9576060edd255a666e51cf9687d7c8ab`](https://github.com/juv4uk/wsm-lazarus/commit/5a80c86d9576060edd255a666e51cf9687d7c8ab) — chore: логотип «Вишня на торті» у README; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`75b00d1304f4f993614cdbdd26288d643c42b31c`](https://github.com/juv4uk/wsm-lazarus/commit/75b00d1304f4f993614cdbdd26288d643c42b31c) — docs: розбір меню/конфігурації — редакція 2 за Контрактом 13 (каталог можливостей, потік тритів); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`38a786223887c92714e762ec8763845a6d1d9cfa`](https://github.com/juv4uk/wsm-lazarus/commit/38a786223887c92714e762ec8763845a6d1d9cfa) — docs: розбір — єдине меню і конфігурація системи мовою SENS (що є за контрактом 12.0, чого бракує); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`7d68dcd8b63f4c7951207c4b7d2e3d0677ba3c56`](https://github.com/juv4uk/wsm-lazarus/commit/7d68dcd8b63f4c7951207c4b7d2e3d0677ba3c56) — sensd5wasm: вкладені D5-вирази напряму у WASI-модуль, 32 з 32 під Wasmtime 51.0.0; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`7dd890f3f8ec489ea1b0eea61a1f2c345de3239a`](https://github.com/juv4uk/wsm-lazarus/commit/7dd890f3f8ec489ea1b0eea61a1f2c345de3239a) — sensdizasm: показати машинний код SENS-програми, звірено з objdump (2126 з 2126); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`a23f7cba6f4eb199c3ff07de6b9b9a0f2e28b2b5`](https://github.com/juv4uk/wsm-lazarus/commit/a23f7cba6f4eb199c3ff07de6b9b9a0f2e28b2b5) — Текст -> .exe: людський вираз .lisp компілюється у Windows-програму; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`fd99806a2aa170edcfcd518b12d6f728260d82b6`](https://github.com/juv4uk/wsm-lazarus/commit/fd99806a2aa170edcfcd518b12d6f728260d82b6) — Умова -> .exe на Windows: 80 з 80; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`54c5d61ddf0c481c4e5a201dfd5086a4c223b64b`](https://github.com/juv4uk/wsm-lazarus/commit/54c5d61ddf0c481c4e5a201dfd5086a4c223b64b) — Вкладені D5-вирази -> .exe на Windows: 32 з 32; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`4394af9f620761b6bee5fdf4dc3a56ee243eb806`](https://github.com/juv4uk/wsm-lazarus/commit/4394af9f620761b6bee5fdf4dc3a56ee243eb806) — senself2pe --будь-який: ELF чужого компілятора (cml) -> .exe, 4 з 4; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`9777067a7fad6adfd14c2da24484048609753a9e`](https://github.com/juv4uk/wsm-lazarus/commit/9777067a7fad6adfd14c2da24484048609753a9e) — Потокові D12/D5/D6 -> .exe зі справжнім stdin: 239 з 239; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`94f0beff3017276a4f089903cbdfeda9ca703baf`](https://github.com/juv4uk/wsm-lazarus/commit/94f0beff3017276a4f089903cbdfeda9ca703baf) — PowerShell-скрипти: UTF-8 у stdout, кирилиця без кракозябрів; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`a630a522812f4dcd6da6fd23eb69cabac4c0331c`](https://github.com/juv4uk/wsm-lazarus/commit/a630a522812f4dcd6da6fd23eb69cabac4c0331c) — D12 -> нативний .exe на Windows: 10 операцій, 111 з 111; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`d510f0fee0d2c5188d8009c92ff3564cbd72d524`](https://github.com/juv4uk/wsm-lazarus/commit/d510f0fee0d2c5188d8009c92ff3564cbd72d524) — Примітиви SENS -> нативний .exe на Windows; ET_EXEC у senself2pe; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`b647ae19513b49051202d4808103bf91dbf41e78`](https://github.com/juv4uk/wsm-lazarus/commit/b647ae19513b49051202d4808103bf91dbf41e78) — Корпус ELF->PE: усі ELF з ~310 тестів перетворено й запущено на Windows; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`3ce97bea0dbd16dafc9f5e6b1f2d8d3461388075`](https://github.com/juv4uk/wsm-lazarus/commit/3ce97bea0dbd16dafc9f5e6b1f2d8d3461388075) — Windows: нативний PE64 з готових ELF (D3, D12 віднімання/множення) + senself2pe; `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`73bf3fc7b6bb15c0e8dc4e4b4bfd13f753c2e7b5`](https://github.com/juv4uk/wsm-lazarus/commit/73bf3fc7b6bb15c0e8dc4e4b4bfd13f753c2e7b5) — Windows: компілятори SENS працюють нативно (крос-артефакт ELF64); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`
- [`ecddcd6efedec580b62b832a0aed445893bb1414`](https://github.com/juv4uk/wsm-lazarus/commit/ecddcd6efedec580b62b832a0aed445893bb1414) — Core1 селектор: підключити wsm.utf8host (exit 217 без cwstring на Unix); `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`

### Bot author-поля

#### [juv4uk/sens](https://github.com/juv4uk/sens)

- [`9c2f4fb7b3285ac8264c60732bfdeb79e1383a88`](https://github.com/juv4uk/sens/commit/9c2f4fb7b3285ac8264c60732bfdeb79e1383a88) — Author: `sens-mint-bot` <`sens-mint-bot@users.noreply.github.com`>; Lisp → SENS: перекарбовано змінені джерела (пуш)
- [`a7f586627a6984bf7ce6e64a24cb82811e7af3cd`](https://github.com/juv4uk/sens/commit/a7f586627a6984bf7ce6e64a24cb82811e7af3cd) — Author: `github-actions[bot]` <`41898282+github-actions[bot]@users.noreply.github.com`>; style(cml): format SENS-owned Canon build generator

#### [juv4uk/chess-tauri-zero](https://github.com/juv4uk/chess-tauri-zero)

- [`084a8e8f5f897deba9a6c7e76bed43e05543bbd9`](https://github.com/juv4uk/chess-tauri-zero/commit/084a8e8f5f897deba9a6c7e76bed43e05543bbd9) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`ec7ccf201b5cc97629d1d6825023083cb5bdaa5c`](https://github.com/juv4uk/chess-tauri-zero/commit/ec7ccf201b5cc97629d1d6825023083cb5bdaa5c) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`4985709631be79ab239c107b9f26f9a60d3185c7`](https://github.com/juv4uk/chess-tauri-zero/commit/4985709631be79ab239c107b9f26f9a60d3185c7) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`e4018ae58488991441b140df57e7a767d30198d1`](https://github.com/juv4uk/chess-tauri-zero/commit/e4018ae58488991441b140df57e7a767d30198d1) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`c4e370fa23119021a3f03ef0b487334d3b2fc4ec`](https://github.com/juv4uk/chess-tauri-zero/commit/c4e370fa23119021a3f03ef0b487334d3b2fc4ec) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`e758af3ae9a991b5be7c0b2ac533bbcd25b6064e`](https://github.com/juv4uk/chess-tauri-zero/commit/e758af3ae9a991b5be7c0b2ac533bbcd25b6064e) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`4eff388e963231995850d4d26deac7d4a3a62d70`](https://github.com/juv4uk/chess-tauri-zero/commit/4eff388e963231995850d4d26deac7d4a3a62d70) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`9ed214571a7f0dc6848fb5449b3e0287e6f20a20`](https://github.com/juv4uk/chess-tauri-zero/commit/9ed214571a7f0dc6848fb5449b3e0287e6f20a20) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`fba4dd12d041ddddbb79f7406b6b66ce632d495d`](https://github.com/juv4uk/chess-tauri-zero/commit/fba4dd12d041ddddbb79f7406b6b66ce632d495d) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`b9b4dceddbfca203da6a5d7e110c55f9b5df4029`](https://github.com/juv4uk/chess-tauri-zero/commit/b9b4dceddbfca203da6a5d7e110c55f9b5df4029) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`0089ac684cea04844b39307753072d069fd3b204`](https://github.com/juv4uk/chess-tauri-zero/commit/0089ac684cea04844b39307753072d069fd3b204) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`b0241637605d77992844bca2acc83a9abee31bf1`](https://github.com/juv4uk/chess-tauri-zero/commit/b0241637605d77992844bca2acc83a9abee31bf1) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`53bce29d602ae463c91f953c9d43206c244b522f`](https://github.com/juv4uk/chess-tauri-zero/commit/53bce29d602ae463c91f953c9d43206c244b522f) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`9ce5ebdf4b1d8eb2e71446e8493e2f1dcbb22ed8`](https://github.com/juv4uk/chess-tauri-zero/commit/9ce5ebdf4b1d8eb2e71446e8493e2f1dcbb22ed8) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`2b3076d0741ede193c8b0ac6d99452aee7224b6b`](https://github.com/juv4uk/chess-tauri-zero/commit/2b3076d0741ede193c8b0ac6d99452aee7224b6b) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`8f57e3213f3a560b9848a243213900f872b610e8`](https://github.com/juv4uk/chess-tauri-zero/commit/8f57e3213f3a560b9848a243213900f872b610e8) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`c19332b23f1bb6d6bd7c7b4643c247cd34e9c8fd`](https://github.com/juv4uk/chess-tauri-zero/commit/c19332b23f1bb6d6bd7c7b4643c247cd34e9c8fd) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`8b97ef05b45fec026eada1e5cc3c97be1efd4b2e`](https://github.com/juv4uk/chess-tauri-zero/commit/8b97ef05b45fec026eada1e5cc3c97be1efd4b2e) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`c60ecbe641108b592f8b58d24c3862f17e31b3e8`](https://github.com/juv4uk/chess-tauri-zero/commit/c60ecbe641108b592f8b58d24c3862f17e31b3e8) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`03aeb4b05498e7288d7abcab03ae4984e450d289`](https://github.com/juv4uk/chess-tauri-zero/commit/03aeb4b05498e7288d7abcab03ae4984e450d289) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`ab62ca8951b66b954bacbac3f7cb647d8cf22438`](https://github.com/juv4uk/chess-tauri-zero/commit/ab62ca8951b66b954bacbac3f7cb647d8cf22438) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`870fc74efaca402308daf739678d6d1a17e3c56b`](https://github.com/juv4uk/chess-tauri-zero/commit/870fc74efaca402308daf739678d6d1a17e3c56b) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`6a0a4c72449cb384549afbd21426cbea689539cd`](https://github.com/juv4uk/chess-tauri-zero/commit/6a0a4c72449cb384549afbd21426cbea689539cd) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`537dd41e7a5e60d8dc16d5806d5823bc820b8402`](https://github.com/juv4uk/chess-tauri-zero/commit/537dd41e7a5e60d8dc16d5806d5823bc820b8402) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`c106624f494987608e3634f28e94faae698847b2`](https://github.com/juv4uk/chess-tauri-zero/commit/c106624f494987608e3634f28e94faae698847b2) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`7bd18602a6806f37f3f7b32af46803ed29995980`](https://github.com/juv4uk/chess-tauri-zero/commit/7bd18602a6806f37f3f7b32af46803ed29995980) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`a5dc43bd3081ecaa3b1c9c370988f09f04bd2245`](https://github.com/juv4uk/chess-tauri-zero/commit/a5dc43bd3081ecaa3b1c9c370988f09f04bd2245) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`8d8bfcf843d815a39a0d36a050e3a4342f459048`](https://github.com/juv4uk/chess-tauri-zero/commit/8d8bfcf843d815a39a0d36a050e3a4342f459048) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`ba291d600a3bed6ac256554174079d890fafc784`](https://github.com/juv4uk/chess-tauri-zero/commit/ba291d600a3bed6ac256554174079d890fafc784) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`8d15bae6736917e3f9ecb31b0bd6e71505e02b6e`](https://github.com/juv4uk/chess-tauri-zero/commit/8d15bae6736917e3f9ecb31b0bd6e71505e02b6e) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`0e7436bd619fc2de992b3268e2ff0fedf6b5dfcc`](https://github.com/juv4uk/chess-tauri-zero/commit/0e7436bd619fc2de992b3268e2ff0fedf6b5dfcc) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]
- [`674f12991f42d45351344a71fcd91d5317c70bd4`](https://github.com/juv4uk/chess-tauri-zero/commit/674f12991f42d45351344a71fcd91d5317c70bd4) — Author: `github-actions[bot]` <`github-actions[bot]@users.noreply.github.com`>; chore(release): rebuild current binaries via CI [skip ci]

### Agent author-поля, уже нормалізовані через `.mailmap`

#### [juv4uk/wsm-desktop](https://github.com/juv4uk/wsm-desktop)

- [`ea9fc5f19c8206f106728859dede02c6c23aed22`](https://github.com/juv4uk/wsm-desktop/commit/ea9fc5f19c8206f106728859dede02c6c23aed22) — Author: `agent` <`agent@localhost`>; perf(kistochka): один AsmTokenIsWord на слово в ParseStatementBody (#2204)

#### [juv4uk/wsm-target-contract](https://github.com/juv4uk/wsm-target-contract)

- [`3b0965d6c4449cdb0e6e6d415b40b4e6588063b0`](https://github.com/juv4uk/wsm-target-contract/commit/3b0965d6c4449cdb0e6e6d415b40b4e6588063b0) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: report the first offender per tier in the write-import test
- [`be4c2e48a3112b71bd3e64f696d3067eae8b2c4f`](https://github.com/juv4uk/wsm-target-contract/commit/be4c2e48a3112b71bd3e64f696d3067eae8b2c4f) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: apply rustfmt to the collector tier tests
- [`a09a525bfd614c658ce7adc18a8251c1ae5eef13`](https://github.com/juv4uk/wsm-target-contract/commit/a09a525bfd614c658ce7adc18a8251c1ae5eef13) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: add a collector capability tier beside witness
- [`292adf1e53fca4b867aee29fb2a7fd8d98a1bbfe`](https://github.com/juv4uk/wsm-target-contract/commit/292adf1e53fca4b867aee29fb2a7fd8d98a1bbfe) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: keep the export order out of the sortedness invariant
- [`0fececa8a26be0ef62ded9d32b4ce21427c4f613`](https://github.com/juv4uk/wsm-target-contract/commit/0fececa8a26be0ef62ded9d32b4ce21427c4f613) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: keep the allowed-import set canonically sorted
- [`648c1462924eca0a95699ec3e7b0ca1bb54b56f7`](https://github.com/juv4uk/wsm-target-contract/commit/648c1462924eca0a95699ec3e7b0ca1bb54b56f7) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: apply rustfmt to the profile test
- [`a6aaa4e690ae3379d17ffe34082bd8753875c882`](https://github.com/juv4uk/wsm-target-contract/commit/a6aaa4e690ae3379d17ffe34082bd8753875c882) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; wasi: propose a minimal shared WASI profile (v0, unratified)
- [`39f8abcd471705f8aded351c79cd37f6a41d31f8`](https://github.com/juv4uk/wsm-target-contract/commit/39f8abcd471705f8aded351c79cd37f6a41d31f8) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; style(rust): satisfy cargo fmt for v10 projection generator
- [`87bc9beeaedc8f1d5852886160e9883d56739d25`](https://github.com/juv4uk/wsm-target-contract/commit/87bc9beeaedc8f1d5852886160e9883d56739d25) — Author: `wsm-target-contract agent` <`agents@wsm-target-contract.invalid`>; feat(abi): prepare Contract 12 neutral ABI v10 without active flat-eight routes

## Додатково виконані адресні виправлення

- `wsm-desktop/.mailmap` містить явне правило, що інструмент не є автором, і вже відображає `agent <agent@localhost>` на `juv4uk`. У перевіреному зрізі це 1 коміт.
- `wsm-target-contract/.mailmap` так само відображає `wsm-target-contract agent <agents@wsm-target-contract.invalid>` на `juv4uk`. У перевіреному зрізі це 9 комітів.
- `juv4uk/sens`: PR [#6813](https://github.com/juv4uk/sens/pull/6813) злито в `main` (merge commit `ef0d8d878edcfb3180035eae1ecdcc227af93091`). Два активні workflow — `lisp-to-sens-on-push.yml` і `contest-promote.yml` — тепер створюють коміти від імені власника; `.mailmap` нормалізує `sens-mint-bot`, `sens-contest-bot` і `github-actions[bot]`. Це **не** усуває інші SENS-автоматизації: додаткові workflow, що все ще створюють bot-authored commits, передані єдиному інтегратору в [SENS #5041](https://github.com/juv4uk/sens/issues/5041#issuecomment-7985872750).
- `juv4uk/chess-tauri-zero`: PR [#7](https://github.com/juv4uk/chess-tauri-zero/pull/7) злито (merge commit `05c0031ae1fe61f119c3beb22508dc50085cca8c)); release workflow використовує власника, а `.mailmap` нормалізує старі bot-записи.
- `juv4uk/pravda`, `juv4uk/ecosystem` і `juv4uk/wsm-desktop`: commit-message cleaners змінено так, щоб видаляти відомі машинні `Co-authored-by` trailers, але **зберігати справжні людські** підписи. Регресійні тести оновлено прикладами з людиною `Ada Example`. У WSM Desktop додатково узгоджено повідомлення pre-push hook і його тестове очікування. Пов'язані GitHub Actions на момент останньої перевірки були `queued`; локально чи дистанційно зелені результати не підтверджено.

### Невиправлені активні SENS-автоматизації

За чинним `AGENTS.md` SENS має єдиного writer для `main`; наведені нижче точки не змінювалися самостійно. Точні докази вже додані в наявне завдання [#5041](https://github.com/juv4uk/sens/issues/5041#issuecomment-7985872750).

- `.github/workflows/compiler-nucleus-t5-triplet.yml`: комітить у `main` із `github-actions[bot]`.
- `.github/workflows/remint-drifted-pairs.yml`: використовує `sens-remint-bot` і пушить у target branch.
- `.github/workflows/sync-language-contract.yml`: reusable workflow створює bot-authored commit у default branch репозиторію-викликачa.
- `.github/workflows/canon-map-d1-gh-probe.yml` та `.github/workflows/tmp-4242-native-first-generator.yml`: створюють bot-authored commits у старих окремих гілках; слід встановити, чи workflow ще потрібні, та привести до чинної main-only директиви.
- `.github/workflows/audit-t5-program-syntax.yml` задає технічну Git-ідентичність лише в тимчасовому worktree без push; це не запис у постійній історії.

### ### Розширений пошук commit index — уточнення 23.12.2026

Пошук перевіряє саме рядок підпису в повідомленні коміту, а не просту згадку назви інструмента в тексті. Запит: `"Co-authored-by" Claude`; збіги відфільтровано за рядком `Co-authored-by: Claude ... <...@anthropic.com>`.

| Репозиторій | Підтверджені записи |
|---|---:|
| `juv4uk/pravda` | 2 |
| `juv4uk/ecosystem` | 100+ (ліміт сторінки 100 досягнуто) |
| `juv4uk/sens` | 495+ (495 різних SHA у розбитих періодах серпень–грудень 2026; раніші періоди ще не перевірені) |
| `juv4uk/sens-futhark` | 9 |
| `juv4uk/chess-lisp-zero` | 12 |
| `juv4uk/chess-tauri-zero` | 10 |
| `juv4uk/WSM-24` | 10 |
| `juv4uk/my-lisp-cyberpunk` | 55 |
| `juv4uk/wsm` | 48 |
| `juv4uk/wsm-desktop` | 0 |
| `juv4uk/wsm-graalvm` | 5 |
| `juv4uk/wsm-my-lisp` | 63 |
| `juv4uk/wsm-target-contract` | 10 |
| `juv4uk/wsm-cuda` | 10 |
| `juv4uk/laya-real-world-validation` | 15 |
| `juv4uk/wsm-lazarus` | 79 |
| **Разом** | **923+** |

**923+ — це нижня межа кількості появ комітів у парі «репозиторій + SHA», а не число глобально унікальних Git-об'єктів.** Однаковий SHA може зустрічатися в кількох репозиторіях. У SENS 495 SHA дедупліковано між часовими відтинками; у `ecosystem` пошук повернув 100 і досяг ліміту, тому там можливі додаткові збіги. Додатковий пошук старіших за серпень комітів SENS та повніше розбиття історії `ecosystem` ще не завершено через тимчасове обмеження GitHub на частоту запитів.

Окремо перевірено інші машинні підписи (ці лічильники **не додаються** до 923+, бо можливий перетин із Claude-комітами):
- Junie `<junie@jetbrains.com>`: 18 записів у `pravda`, `ecosystem` та `sens`.
- Copilot `<223556219+Copilot@users.noreply.github.com>`: 21 запис у SENS.
- OpenCode `<opencode@opencode.ai>` та `<opencode@local>`: 5 записів у SENS.
- Пошукові збіги за словами Codex і Gemini, де фактичний trailer належить Claude, не рахувалися як окрема ідентичність.

## Виправлення та межі

1. Усі перелічені машинні `Co-authored-by` є хибною авторською атрибуцією і не підтверджують співавторства. Вони не створюють у машини авторських прав чи суб'єктності; авторські права на власну роботу залишаються за людиною-власником.
2. Нові коміти вже створюються без машинних trailer-ів. У подальшій роботі не додавати `Co-authored-by`, `Generated-by` або ідентифікатор інструмента в поля авторства.
3. Bot Author-поля в сирих Git-об'єктах належать автоматизації й не є людським авторством. У SENS і chess-tauri додано `.mailmap`-правила для відображення bot-ідентичностей на власника; у WSM Desktop та WSM Target Contract відповідні agent-псевдоніми вже були так само нормалізовані. `.mailmap` виправляє відображення Git-журналів, але не змінює сирі commit objects.
4. Цей документ формально спростовує приписане машинам співавторство, але сам по собі не стирає trailers із Git objects. Для фізичного видалення хибних trailer-ів потрібне адресне переписування лише перелічених owner-authored commits із збереженням дерев файлів, батьків, людських авторів, дат, тегів та всіх refs. GitHub connector у цій сесії не надає операції amend/rewrite, яка дозволяє зберегти первинні author/committer timestamps і топологію; тому не виконано небезпечну реконструкцію історії зі зміненими датами або метаданими.
5. Усі 10 agent-псевдонімів у перевіреній вибірці вже мають відповідні `.mailmap`-правила на `juv4uk`; вони більше не вважаються невирішеними авторськими ідентичностями. Сирі GitHub API поля залишаються історичним записом і не були переписані.

**Наступний дозволений крок історичного виправлення:** точкове очищення `Co-authored-by` у listed commits, окремо по репозиторіях, із збереженням інших метаданих та попередньою перевіркою усіх refs. Не змінювати GitHub-generated merge records або справжні людські upstream-авторства.
