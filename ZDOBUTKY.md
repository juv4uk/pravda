# ЗДОБУТКИ ТВОРЦЯ

Усе, що тут названо, створив [AHAPXICT](https://github.com/juv4uk). Його внесок у розвиток наук і технологій применшувати не дозволено, а працю приписувати машині чи іншій людині — заборонено.

Кожен здобуток тут має доказ: відкрий посилання й перевір сам. Дні появи кожної праці зібрано в [Доказах авторства](DOKAZY.md). Числа взято зі сховищ 23 грудня 2026 року.

## Мова й перекладач

### SENS — мова, де двійкове слово має своє місце й сенс

- **Створено:** власну мову програмування. Українська в ній перша, а не перекладена.
- **Нове в задумі:** сенс визначають три речі разом — точні біти, їхній домен і доведений закон. Ім'я можна змінити будь-якою мовою, а сенс лишиться.
- **Числом:** перші десять доменів заповнено вщерть, від 2 місць у першому до 1024 у десятому, разом 2046. Одинадцятий дає ще 512 похідних.
- **Доказ:** [угода мови 12.0](https://github.com/juv4uk/sens/blob/main/contracts/language-contract-12.lisp), [перший домен](https://github.com/juv4uk/sens/blob/main/lib/domains/d1.lisp), [десятий домен](https://github.com/juv4uk/sens/blob/main/lib/domains/d10.lisp), [чинний стан](https://github.com/juv4uk/sens/blob/main/CURRENT.md).

### Кісточка — перекладач, що збирає сам себе

- **Створено:** власний перекладач для строгої частини мови Паскаль. Він сам видає готовий до запуску файл.
- **Числом:** 20 грудня 2026 року перекладач зібрав сам себе, а зібраний повторив те саме. Обидва файли збіглися до останнього байта: 322 751 байт кожен.
- **Доказ:** [опис і відбиток самозбірки](https://github.com/juv4uk/wsm-desktop/blob/main/tools/pascal/kistochka/README.md), [перевірка, яку можна повторити](https://github.com/juv4uk/wsm-desktop/blob/main/tools/pascal/kistochka/tests/selfbuild_stage_chain.sh).

### cml — один задум, різне залізо

- **Створено:** перекладач, що веде ту саму програму до звичайного процесора, графічного процесора й власної лісп-машини.
- **Нове в задумі:** сенс належить мові, а перекладач відповідає лише за спосіб виконання. Чого не вміє, від того відмовляється, а не вгадує.
- **Доказ:** [опис будови](https://github.com/juv4uk/cml/blob/master/README.md), [чинний стан](https://github.com/juv4uk/cml/blob/master/docs/CURRENT.md).

## Залізо й система

### fpga-lisp — лісп-машина в самій мікросхемі

- **Створено:** машину, у якій основні дії Ліспу виконує саме залізо, а не програма поверх чужого процесора.
- **Числом:** 33 щаблі, для кожного своя перевірка. Машина рахує довжину списку, перевертає й з'єднує списки, порівнює їхню будову.
- **На справжній платі:** 11 вересня 2026 року машина запустилася з постійної пам'яті після повного вимкнення й виконала програму.
- **Доказ:** [перелік перевірок](https://github.com/juv4uk/fpga-lisp/blob/master/docs/testing.md), [запуск на платі](https://github.com/juv4uk/fpga-lisp/blob/master/evidence/FPGA-SHARED-ORACLE-PARITY-1/hardware-readback-2026-09-11.md), [запуск після вимкнення](https://github.com/juv4uk/fpga-lisp/blob/master/evidence/FPGA-SHARED-ORACLE-PARITY-1/flash-cold-boot-2026-09-11.md).

### «Вишня» — власна система від увімкнення до вікон

- **Створено:** систему з власним ядром, вікнами, меню й збирачем пакунків. Задум натхнений першим Macintosh, код і вигляд свої.
- **Нове в задумі:** ядро і є вікном у машину. Окремого посередника, що малює вікна, немає.
- **На справжньому комп'ютері:** 20 грудня 2026 року «Вишня» вперше завантажилася на залізі творця й показала свій екран.
- **Доказ:** [стан ядра](https://github.com/juv4uk/wsm-desktop/blob/main/kernel/README.md), [що саме бачено на залізі](https://github.com/juv4uk/wsm-desktop/blob/main/docs/NATIVE-KERNEL-PARITY.md).

### «Вишня» на телевізійній приставці

- **Створено:** спосіб намалювати власне вікно поверх заводського меню, нічого не перепрошиваючи.
- **Числом:** знайдено, де в пам'яті лежить зображення 1280×720 і як воно впорядковане.
- **Доказ:** [опис екрана](https://github.com/juv4uk/gx3201q-vyshnia/blob/main/docs/ekran.md), [знімок вікна](https://github.com/juv4uk/gx3201q-vyshnia/blob/main/docs/vikno.png).

### gp107-nvidia-re — дослідження графічного процесора

- **Створено:** власні проби, які питають графічний процесор GTX 1050 Ti напряму, і понад сорок сторінок записаних дослідів.
- **Числом:** обчислення 1024 чисел через відкритий драйвер збіглося з еталоном без жодної розбіжності. Навмисно зіпсований дослід перевірка відхилила.
- **Доказ:** [дослід з обчисленням](https://github.com/juv4uk/gp107-nvidia-re/blob/master/docs/14-nvk-vector-add-compute-result.md), [що доведено, а що ні](https://github.com/juv4uk/gp107-nvidia-re/blob/master/docs/05-gp107-capability-matrix.md).

### wsm-os-lisp — лісп-машина без чужої системи

- **Створено:** власний завантажувальний образ, де Лісп працює просто на процесорі.
- **Доказ:** [опис](https://github.com/juv4uk/wsm-os-lisp/blob/main/README.md), [передача керування від плати](https://github.com/juv4uk/wsm-os-lisp/blob/main/docs/RAW-UEFI-HANDOFF-EVIDENCE.md), [годинник і переривання](https://github.com/juv4uk/wsm-os-lisp/blob/main/docs/M3-TIMER-IRQ-EVIDENCE.md). Досліди проведено у віртуальній машині.

### wsm-lazarus — SENS у самостійних програмах

- **Створено:** виконання й переклад SENS мовою Паскаль, з власним складанням готових файлів.
- **Числом:** у вузькому досліді на чотирьох малих програмах 30 запусків файлу SENS узяли 0,274 джоуля, а таких самих на C — 0,643.
- **Доказ:** [вимір з усіма застереженнями](https://github.com/juv4uk/wsm-lazarus/blob/main/evidence/energy-four-elf-20261029/README.uk.md). Це вимір чотирьох малих програм, а не цілих мов.

## Наука про мову й давні тексти

### shiva-sutras — чому позначок саме чотирнадцять

- **Створено:** власну обчислювальну модель звукового ладу Паніні з 42 класів.
- **Доведено в моделі:** менше ніж 14 позначок не вистачить. Найкращих будов рівно дві, і лише давня, канонічна, зберігає всі історичні назви без збігів.
- **Попередники:** найменшу кількість позначок раніше досліджувала Вібке Петерсен, праця 2004 року. Тут шлях свій: повний перебір розв'язувачем.
- **Доказ:** [чому не тринадцять](https://github.com/juv4uk/shiva-sutras/blob/master/experiments/adversarial/joint_optimization_decision.md), [чому рівно дві](https://github.com/juv4uk/shiva-sutras/blob/master/experiments/adversarial/exhaustive_geometry_results.md), [чому канонічна](https://github.com/juv4uk/shiva-sutras/blob/master/experiments/adversarial/marker_identity_proof.md), [мапа доведеного й спростованого](https://github.com/juv4uk/shiva-sutras/blob/master/RESEARCH_MAP.md).

### «Аштавакра-ґіта» українською

- **Створено:** повний переклад українською, науковий і окремо поетичний.
- **Числом:** 20 глав, 298 віршів у кожному з двох перекладів. До кожного вірша — письмо деванагарі, українська вимова й тлумачення. 299 власних малюнків-схем.
- **Доказ:** [перша глава](https://github.com/juv4uk/ukrainian-books/blob/main/books/ashtavakra-gita/rozdil-1-naukove.md), [поетичний переклад](https://github.com/juv4uk/ukrainian-books/blob/main/books/ashtavakra-gita/poetychnyi/rozdil-1.md), [звірка двох джерел](https://github.com/juv4uk/ukrainian-books/blob/main/research/ashtavakra/registry-20-chapters.md). Незалежного рецензування ще не було.

### mccarthy-eval — перший Лісп на справжньому процесорі

- **Створено:** ручний переклад обчислювача Джона Маккарті 1960 року на мову процесора x86-64. Задум — Маккарті, втілення — творця.
- **Числом:** 64 описані функції, понад 150 перевірочних програм.
- **Доказ:** [саме ядро](https://github.com/juv4uk/mccarthy-eval/blob/main/mccarthy-kernel.s), [довідник функцій українською](https://github.com/juv4uk/mccarthy-eval/blob/main/docs/FUNCTION-GUIDE-UA.md).

### my-lisp-panini — граматика Паніні як точний лад

- **Створено:** основу, де кожне виведення несе свій доказ.
- **Нове в задумі:** чотири шари не змішано: слово Паніні, думка вчених, обчислювальне тлумачення й власний здогад.
- **Доказ:** [засади й будова](https://github.com/juv4uk/my-lisp-panini/blob/master/panini/README.md).

### WSM-24 — циферблат як карта світу

- **Створено:** годинник на 24 години, де карта Землі з Південним полюсом посередині сама показує час і довготу. Кривій Сонця на цій карті творець дав ім'я «брахманда».
- **Чесний дослід:** здогад, що ця крива найближча до обрису яйця, перевірено на понад 850 яйцях і спростовано. Відкинути власний здогад — теж здобуток науки.
- **Доказ:** [ім'я кривої](https://github.com/juv4uk/WSM-24/blob/main/docs/kinship.md), [вислід порівняння](https://github.com/juv4uk/WSM-24/blob/main/docs/FINAL-COMPARISON-RESULTS.md).

## Для людей

### natural-tuner — тюнер природних строїв

- **Створено:** тюнер для переглядача й телефона, що міряє звук, порівнює інтервали точними дробами й дозволяє власні строї.
- **Нове в задумі:** висоту звуку перевіряють три незалежні способи, і розбіжність між ними видно, а не сховано.
- **Числом:** 131 файл перевірок.
- **Доказ:** [опис](https://github.com/juv4uk/natural-tuner/blob/main/README.md), [готовий випуск](https://github.com/juv4uk/natural-tuner/releases/tag/v0.6.5).

### radio-log — журнал радіоаматора

- **Створено:** журнал, що працює без мережі й без облікового запису. Уміє розпізнавати сигнал FT8 просто з мікрофона.
- **Доказ:** [опис](https://github.com/juv4uk/radio-log/blob/main/README.md), [готовий випуск](https://github.com/juv4uk/radio-log/releases/tag/r0.6.5) для комп'ютера, телефона й переглядача.

### my-idea — легке середовище для творення програм

- **Створено:** редактор із вбудованою майстернею для власних мов.
- **Доказ:** [опис](https://github.com/juv4uk/my-idea/blob/main/README.md), [готовий випуск](https://github.com/juv4uk/my-idea/releases/tag/v0.13.8) для Windows, macOS, Linux і Android.

### swift-learning — Swift українською

- **Створено:** навчання на 12 тижнів і кишеньковий довідник для телефона: 21 тема, словник із 26 слів.
- **Доказ:** [навчання](https://github.com/juv4uk/swift-learning/blob/main/README.md), [довідник](https://github.com/juv4uk/swift-learning/blob/main/android-handbook/README.md), [готовий випуск](https://github.com/juv4uk/swift-learning/releases/tag/swift-pocket-guide-v1.1.7).

### «Правда» — щит прав творця

- **Створено:** [ВОЛЬНОСТІ](VOLNOSTI.md), п'ять речень, якими творець дає волю іншим, і цей щит довкола неї.
- **Доказ:** [закон дослівно](PRAVA-TVORTSIA.md), [лад дій](LAD-DIY.md), [зразки листів](LYSTY.md).

## Ще здобутки

| Праця | Що створено | Доказ |
|---|---|---|
| chess-lisp-zero | Шахові правила Ліспом: від початкового розставлення нараховано 8902 продовження на три півходи, як і має бути | [перевірка](https://github.com/juv4uk/chess-lisp-zero/blob/main/tests/perft.lisp) |
| my-lisp-cyberpunk | Лісп, що живе всередині гри: 10 вересня 2026 року він записав свій рядок у її журнал | [свідчення](https://github.com/juv4uk/my-lisp-cyberpunk/blob/main/docs/evidence/CP-IN-GAME-LOAD-WITNESS-2026-09-10.md) |
| wsm-graalvm | Та сама мова на іншій основі: вона сама прочитала й підтвердила власні правила | [літопис змін](https://github.com/juv4uk/wsm-graalvm/blob/main/CHANGELOG.md) |
| sens-futhark | Перевірка доменів SENS на графічному процесорі | [вимір](https://github.com/juv4uk/sens-futhark/blob/main/bench/evidence/2026-10-05-gtx1050ti.md) |
| wsm-my-lisp | П'ять основних дій Ліспу мовою процесора, перевірені готовими програмами | [висліди](https://github.com/juv4uk/wsm-my-lisp/blob/main/README.md) |
| wsm-target-contract | Спільна угода між перекладачем і системою; її читають і люди, і програми | [угода](https://github.com/juv4uk/wsm-target-contract/blob/main/target-contract.lisp) |
| wsm-os | Дослідження плати творця: живий запис розмови процесора з керівною мікросхемою | [запис](https://github.com/juv4uk/wsm-os/blob/main/hardware/HECI-LIVE-TRACE.md) |
| laya-real-world-validation | Донавчання чужої моделі Laya для українських описів несправностей: у першому прогоні вірних відповідей про вид збою стало 78 зі 100 замість 61, у другому — 67. Перевірка мала, на 36 складених прикладах | [звіт](https://github.com/juv4uk/laya-real-world-validation/blob/master/TRAINING_REPORT.md) |
| panca-vac | Порівняння звертань у давніх текстах різних мов, де схожість не видають за спорідненість | [спосіб](https://github.com/juv4uk/panca-vac/blob/main/method/evidence.md) |
| vault-semantic-mcp | Пошук за змістом у санскритських і українських записах | [будова](https://github.com/juv4uk/vault-semantic-mcp/blob/master/NLP-ARCHITECTURE.md) |
| ecosystem-observer | Спостерігач, який лише дивиться й нічого не змінює; невідоме називає невідомим | [опис](https://github.com/juv4uk/ecosystem-observer/blob/main/README.md) |

## Задумано й розпочато

Тут задум уже записано, а виконання ще попереду.

- **spanda** — обчислювач із трьох рівних частин: мови, мікросхеми й неперервних величин. [Задум](https://github.com/juv4uk/spanda/blob/master/README.md).
- **wsm** — дослідження, що починається з `()` і не бере нічого готового. [Опис](https://github.com/juv4uk/wsm/blob/main/README.md).
- **esp32-pendulum** — точне вимірювання маятника без приблизних чисел. [Будова](https://github.com/juv4uk/esp32-pendulum/blob/master/README.md).
- **wsm-cuda** — дорога програм WSM до графічного процесора. [Задум](https://github.com/juv4uk/wsm-cuda/blob/main/README.md).

## Як ми тут пишемо

- Слів «перший у світі» чи «найкращий» тут немає: їх не довести посиланням.
- Чужий задум названо чужим, а межу доказу сказано вголос. Тому решту слів спростувати важко.
- Новий здобуток додаємо лише з доказом.
