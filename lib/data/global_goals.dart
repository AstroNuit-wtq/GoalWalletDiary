import '../models/goal.dart';

/// 100 глобальных целей, которые пользователь может выбрать и стремиться к ним.
final List<Goal> kGlobalGoals = [
  // Health (1-10)
  Goal(id: 'g001', title: 'Пить 2 литра воды в день', description: 'Формируй привычку пить достаточно воды каждый день.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g002', title: 'Спать 7–8 часов каждую ночь', description: 'Качественный сон — основа здоровья и продуктивности.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g003', title: 'Медитировать 10 минут в день', description: 'Снижай стресс и улучшай фокус через ежедневную практику.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g004', title: 'Делать зарядку по утрам', description: '5–15 минут лёгкой зарядки каждый день.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g005', title: 'Отказаться от сахара на 30 дней', description: 'Сбрось зависимость от сахара и почувствуй разницу.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g006', title: 'Проходить 10 000 шагов ежедневно', description: 'Классическая цель для поддержания активности.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g007', title: 'Есть больше овощей и фруктов', description: 'Минимум 5 порций овощей/фруктов в день.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g008', title: 'Регулярно проверять здоровье', description: 'Плановые обследования раз в год.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g009', title: 'Уменьшить время перед экраном', description: 'Ограничь соцсети и новости до 1 часа в день.', category: GoalCategory.health, isGlobal: true),
  Goal(id: 'g010', title: 'Практиковать глубокое дыхание', description: 'Техники дыхания при стрессе.', category: GoalCategory.health, isGlobal: true),

  // Fitness (11-20)
  Goal(id: 'g011', title: 'Тренироваться 3 раза в неделю', description: 'Силовые или кардио — главное регулярность.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g012', title: 'Пробежать 5 км без остановки', description: 'Построй выносливость шаг за шагом.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g013', title: 'Сделать 50 отжиманий за раз', description: 'Сила верхней части тела.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g014', title: 'Йога 2 раза в неделю', description: 'Гибкость, баланс и спокойствие.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g015', title: 'Похудеть на 5 кг', description: 'Здоровое снижение веса через привычки.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g016', title: 'Набрать мышечную массу', description: 'Прогрессия в силовых тренировках.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g017', title: 'Научиться плавать', description: 'Или улучшить технику плавания.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g018', title: 'Сделать подтягивания', description: 'От 0 до 10+ подтягиваний.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g019', title: 'Участвовать в соревнованиях', description: 'Забег, триатлон или турнир.', category: GoalCategory.fitness, isGlobal: true),
  Goal(id: 'g020', title: 'Растяжка каждый день', description: 'Улучши гибкость и снизь риск травм.', category: GoalCategory.fitness, isGlobal: true),

  // Finance (21-30)
  Goal(id: 'g021', title: 'Создать подушку безопасности', description: '3–6 месяцев расходов на отдельном счёте.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g022', title: 'Вести бюджет ежемесячно', description: 'Контролируй доходы и расходы.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g023', title: 'Откладывать 20% от дохода', description: 'Правило «заплати себе сначала».', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g024', title: 'Погасить все долги', description: 'Кредитные карты, займы и т.д.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g025', title: 'Инвестировать регулярно', description: 'Начни с индекса или ETF.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g026', title: 'Увеличить доход на 30%', description: 'Через навыки, подработку или карьеру.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g027', title: 'Купить первую недвижимость', description: 'Долгосрочная финансовая цель.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g028', title: 'Создать пассивный доход', description: 'Дивиденды, аренда, роялти.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g029', title: 'Изучить финансовую грамотность', description: 'Книги, курсы, практика.', category: GoalCategory.finance, isGlobal: true),
  Goal(id: 'g030', title: 'Отказаться от импульсивных покупок', description: 'Правило 30 дней перед крупной покупкой.', category: GoalCategory.finance, isGlobal: true),

  // Career (31-40)
  Goal(id: 'g031', title: 'Получить повышение', description: 'Или новую должность в течение года.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g032', title: 'Сменить работу на лучшую', description: 'Найти роль с ростом и интересом.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g033', title: 'Научиться новому навыку', description: 'Программирование, дизайн, маркетинг и т.д.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g034', title: 'Построить личный бренд', description: 'LinkedIn, портфолио, контент.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g035', title: 'Найти ментора', description: 'Человек, который поможет расти.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g036', title: 'Выступить на конференции', description: 'Или провести вебинар.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g037', title: 'Запустить свой проект', description: 'Side-project или стартап.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g038', title: 'Стать экспертом в нише', description: 'Глубокие знания + признание.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g039', title: 'Улучшить soft skills', description: 'Коммуникация, лидерство, переговоры.', category: GoalCategory.career, isGlobal: true),
  Goal(id: 'g040', title: 'Найти баланс работа–жизнь', description: 'Чёткие границы и отдых.', category: GoalCategory.career, isGlobal: true),

  // Education (41-50)
  Goal(id: 'g041', title: 'Прочитать 24 книги за год', description: '2 книги в месяц.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g042', title: 'Выучить новый язык', description: 'До уровня B1–B2.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g043', title: 'Пройти онлайн-курс', description: 'Coursera, Udemy или аналог.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g044', title: 'Получить сертификат', description: 'Профессиональный или академический.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g045', title: 'Вести конспект знаний', description: 'Система заметок (Zettelkasten / Notion).', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g046', title: 'Изучить историю', description: 'Глубоко понять один период или страну.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g047', title: 'Научиться играть на инструменте', description: 'Гитара, пианино, укулеле…', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g048', title: 'Освоить программирование', description: 'Python, JS, или другой язык.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g049', title: 'Посещать лекции/подкасты', description: 'Регулярное обучение через аудио.', category: GoalCategory.education, isGlobal: true),
  Goal(id: 'g050', title: 'Написать свою книгу/блог', description: 'Делись знаниями с миром.', category: GoalCategory.education, isGlobal: true),

  // Relationships (51-60)
  Goal(id: 'g051', title: 'Звонить родителям каждую неделю', description: 'Поддерживай связь с близкими.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g052', title: 'Проводить качественное время с партнёром', description: 'Свидания без телефонов.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g053', title: 'Найти новых друзей', description: 'Через хобби, события, сообщества.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g054', title: 'Практиковать активное слушание', description: 'Быть по-настоящему присутствующим.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g055', title: 'Выражать благодарность', description: 'Говори «спасибо» и пиши письма.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g056', title: 'Прощать обиды', description: 'Отпускай прошлое ради себя.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g057', title: 'Помогать другим', description: 'Волонтёрство или поддержка друзей.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g058', title: 'Улучшить коммуникацию в семье', description: 'Честные разговоры без обвинений.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g059', title: 'Научиться говорить «нет»', description: 'Защищай свои границы.', category: GoalCategory.relationships, isGlobal: true),
  Goal(id: 'g060', title: 'Праздновать успехи близких', description: 'Будь их самым большим болельщиком.', category: GoalCategory.relationships, isGlobal: true),

  // Personal (61-70)
  Goal(id: 'g061', title: 'Вести дневник', description: 'Рефлексия каждый вечер или утро.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g062', title: 'Выйти из зоны комфорта раз в неделю', description: 'Новый опыт, даже маленький.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g063', title: 'Развить уверенность в себе', description: 'Через действия и самосострадание.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g064', title: 'Сформировать утренний ритуал', description: 'Час для себя перед началом дня.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g065', title: 'Отказаться от вредных привычек', description: 'Курение, алкоголь, прокрастинация.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g066', title: 'Практиковать благодарность', description: '3 вещи, за которые ты благодарен каждый день.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g067', title: 'Навести порядок в доме', description: 'Минимализм и чистота.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g068', title: 'Научиться говорить публично', description: 'Toastmasters или практика.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g069', title: 'Создать vision board', description: 'Визуализируй желаемое будущее.', category: GoalCategory.personal, isGlobal: true),
  Goal(id: 'g070', title: 'Провести цифровой детокс', description: 'Выходные без соцсетей.', category: GoalCategory.personal, isGlobal: true),

  // Creativity (71-80)
  Goal(id: 'g071', title: 'Рисовать каждый день', description: 'Даже 10 минут — это прогресс.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g072', title: 'Писать рассказы/стихи', description: 'Развивай литературный голос.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g073', title: 'Создавать музыку', description: 'Композиции или каверы.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g074', title: 'Фотографировать осознанно', description: 'Ежедневный фото-челлендж.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g075', title: 'Сделать свой подкаст', description: 'Или YouTube-канал.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g076', title: 'Рукоделие / крафт', description: 'Вязание, дерево, керамика…', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g077', title: 'Дизайн интерьера', description: 'Преобрази своё пространство.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g078', title: 'Изучить фотошоп / Figma', description: 'Цифровое творчество.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g079', title: 'Написать сценарий', description: 'Короткометражка или сериал.', category: GoalCategory.creativity, isGlobal: true),
  Goal(id: 'g080', title: 'Танцевать регулярно', description: 'Для тела и души.', category: GoalCategory.creativity, isGlobal: true),

  // Travel (81-90)
  Goal(id: 'g081', title: 'Посетить 5 новых стран', description: 'В течение ближайших 3 лет.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g082', title: 'Путешествовать в одиночку', description: 'Один раз — и ты изменишься.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g083', title: 'Жить в другой стране месяц', description: 'Digital nomad опыт.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g084', title: 'Побывать в Японии', description: 'Или другой dream-стране.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g085', title: 'Кемпинг / поход с палаткой', description: 'Природа без комфорта города.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g086', title: 'Изучить местную культуру', description: 'Глубоко, а не только туристически.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g087', title: 'Сфотографировать 100 красивых мест', description: 'Создай свой альбом мира.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g088', title: 'Попробовать местную кухню', description: 'В каждой новой стране.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g089', title: 'Путешествовать на поезде', description: 'Медленные путешествия.', category: GoalCategory.travel, isGlobal: true),
  Goal(id: 'g090', title: 'Составить bucket list путешествий', description: 'И начать его выполнять.', category: GoalCategory.travel, isGlobal: true),

  // Spirituality & Mindfulness (91-100)
  Goal(id: 'g091', title: 'Ежедневная практика осознанности', description: 'Mindfulness в повседневности.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g092', title: 'Читать духовную литературу', description: 'Философия, религия, самопознание.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g093', title: 'Вести дневник благодарности', description: 'Каждый день 3 благодарности.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g094', title: 'Провести ретрит', description: 'Тишина, природа, медитация.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g095', title: 'Практиковать йогу нидра', description: 'Глубокое расслабление.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g096', title: 'Изучить философию стоицизма', description: 'Практическая мудрость.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g097', title: 'Найти своё предназначение', description: 'Ikigai или похожий фреймворк.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g098', title: 'Практиковать прощение', description: 'Себя и других.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g099', title: 'Служить другим', description: 'Волонтёрство как духовная практика.', category: GoalCategory.spirituality, isGlobal: true),
  Goal(id: 'g100', title: 'Жить в настоящем моменте', description: 'Меньше сожалений о прошлом и тревог о будущем.', category: GoalCategory.spirituality, isGlobal: true),
];
