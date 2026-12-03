<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Превью для YouTube | Портфолио</title>
    <style>
        /* ---------- БАЗОВЫЕ СТИЛИ И ПЕРЕМЕННЫЕ ---------- */
        :root {
            --bg-color: #f7f7f8;
            --text-main: #111;
            --text-muted: #555;
            --accent: #ff5722;
            --accent-hover: #e64a19;
            --card-bg: #ffffff;
            --border-radius: 20px;
            --font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: var(--font-family);
            background-color: var(--bg-color);
            color: var(--text-main);
            line-height: 1.6;
            overflow-x: hidden;
        }

        .container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* ---------- АНИМАЦИИ ПОЯВЛЕНИЯ ---------- */
        .reveal {
            opacity: 0;
            transform: translateY(30px);
            transition: opacity 0.7s ease, transform 0.7s ease;
        }
        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }

        /* ---------- ЧАСТИЦЫ В HERO ---------- */
        .particles {
            position: absolute;
            inset: 0;
            overflow: hidden;
            pointer-events: none;
            z-index: 1;
        }
        .particle {
            position: absolute;
            bottom: -20px;
            width: 6px;
            height: 6px;
            background: var(--accent);
            border-radius: 50%;
            opacity: 0;
            animation: floatUp 8s infinite ease-in;
        }
        .particle:nth-child(1)  { left: 10%; animation-delay: 0s;   width: 4px; height: 4px; }
        .particle:nth-child(2)  { left: 20%; animation-delay: 1.5s; width: 6px; height: 6px; }
        .particle:nth-child(3)  { left: 30%; animation-delay: 3s;   width: 3px; height: 3px; }
        .particle:nth-child(4)  { left: 40%; animation-delay: 0.7s; width: 5px; height: 5px; }
        .particle:nth-child(5)  { left: 50%; animation-delay: 2.2s; width: 4px; height: 4px; }
        .particle:nth-child(6)  { left: 60%; animation-delay: 4s;   width: 6px; height: 6px; }
        .particle:nth-child(7)  { left: 70%; animation-delay: 1s;   width: 3px; height: 3px; }
        .particle:nth-child(8)  { left: 80%; animation-delay: 3.5s; width: 5px; height: 5px; }
        .particle:nth-child(9)  { left: 90%; animation-delay: 2.8s; width: 4px; height: 4px; }
        .particle:nth-child(10) { left: 15%; animation-delay: 5s;   width: 3px; height: 3px; }

        @keyframes floatUp {
            0%   { transform: translateY(0) scale(1); opacity: 0; }
            10%  { opacity: 0.6; }
            90%  { opacity: 0.6; }
            100% { transform: translateY(-600px) scale(0.3); opacity: 0; }
        }

        /* ---------- ШАПКА / HERO ---------- */
        .hero {
            padding: 120px 0 80px;
            text-align: center;
            background: radial-gradient(circle at top, #ffffff, #f0f0f0);
            border-bottom: 1px solid #e5e5e5;
            position: relative;
            overflow: hidden;
            z-index: 2;
        }
        .hero::before {
            content: '';
            position: absolute;
            top: -50%; left: -50%;
            width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(255,87,34,0.05) 0%, transparent 60%);
            animation: rotate 20s linear infinite;
            pointer-events: none;
        }
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        .badge {
            display: inline-block;
            background: rgba(255, 87, 34, 0.1);
            color: var(--accent);
            padding: 8px 16px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.9rem;
            margin-bottom: 20px;
            border: 1px solid rgba(255, 87, 34, 0.2);
            position: relative;
            z-index: 2;
        }

        .hero h1 {
            font-size: clamp(2.5rem, 5vw, 4rem);
            font-weight: 800;
            letter-spacing: -1.5px;
            margin-bottom: 20px;
            line-height: 1.1;
            position: relative;
            z-index: 2;
        }
        .hero h1 span { color: var(--accent); }
        .hero p {
            font-size: clamp(1rem, 2vw, 1.2rem);
            color: var(--text-muted);
            max-width: 650px;
            margin: 0 auto 35px;
            position: relative;
            z-index: 2;
        }

        /* ---------- КНОПКИ С БЛИКОМ ---------- */
        .btn {
            display: inline-block;
            background-color: var(--accent);
            color: #fff;
            text-decoration: none;
            padding: 18px 40px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: all 0.3s ease;
            box-shadow: 0 6px 20px rgba(255, 87, 34, 0.3);
            position: relative;
            z-index: 2;
            border: none;
            cursor: pointer;
            overflow: hidden;
        }
        .btn::before {
            content: '';
            position: absolute;
            top: 0; left: -100%;
            width: 100%; height: 100%;
            background: linear-gradient(120deg, transparent, rgba(255,255,255,0.4), transparent);
            transition: left 0.6s ease;
        }
        .btn:hover::before { left: 100%; }
        .btn:hover {
            background-color: var(--accent-hover);
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(255, 87, 34, 0.4);
        }
        .btn-pulse { animation: pulse 2s infinite; }
        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(255, 87, 34, 0.4); }
            70% { box-shadow: 0 0 0 15px rgba(255, 87, 34, 0); }
            100% { box-shadow: 0 0 0 0 rgba(255, 87, 34, 0); }
        }

        /* Кнопка "Показать все" — вторичный стиль */
        .btn-secondary {
            background: transparent;
            color: var(--accent);
            border: 2px solid var(--accent);
            box-shadow: none;
            margin-top: 40px;
            display: block;
            margin-left: auto;
            margin-right: auto;
            width: fit-content;
        }
        .btn-secondary:hover {
            background: var(--accent);
            color: #fff;
            box-shadow: 0 10px 30px rgba(255, 87, 34, 0.3);
        }

        /* ---------- СЕКЦИИ ---------- */
        section { padding: 80px 0; position: relative; z-index: 2; }
        .section-title {
            font-size: clamp(1.8rem, 3vw, 2.5rem);
            font-weight: 800;
            margin-bottom: 15px;
            text-align: center;
            letter-spacing: -0.5px;
        }
        .section-subtitle {
            text-align: center;
            color: var(--text-muted);
            margin-bottom: 50px;
            font-size: 1.1rem;
        }

        /* ---------- ПОРТФОЛИО ---------- */
        .portfolio-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
        }
        .portfolio-item {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            overflow: hidden;
            aspect-ratio: 16 / 9;
            cursor: pointer;
            transition: transform 0.4s ease, box-shadow 0.4s ease, opacity 0.5s ease;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            position: relative;
            opacity: 1;
        }
        .portfolio-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            transition: transform 0.4s ease;
        }
        .portfolio-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.12);
            z-index: 2;
        }
        .portfolio-item:hover img {
            transform: scale(1.05);
        }
        .portfolio-item::after {
            content: 'Смотреть';
            position: absolute;
            bottom: 10px; left: 10px;
            background: rgba(0,0,0,0.7);
            color: #fff;
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 0.75rem;
            opacity: 0;
            transition: opacity 0.3s;
        }
        .portfolio-item:hover::after { opacity: 1; }

        /* Скрытые работы (для кнопки "Показать все") */
        .portfolio-item.hidden-item {
            display: none;
        }
        .portfolio-item.hidden-item.show {
            display: block;
            animation: fadeInUp 0.6s ease forwards;
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ---------- ЛАЙТБОКС ---------- */
        .lightbox {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.92);
            z-index: 9999;
            justify-content: center;
            align-items: center;
            padding: 20px;
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        .lightbox.open {
            display: flex;
            opacity: 1;
        }
        .lightbox-img {
            max-width: 90vw;
            max-height: 85vh;
            border-radius: 12px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.5);
            object-fit: contain;
            animation: zoomIn 0.3s ease;
        }
        @keyframes zoomIn {
            from { transform: scale(0.9); opacity: 0; }
            to   { transform: scale(1); opacity: 1; }
        }
        .lightbox-close {
            position: absolute;
            top: 20px; right: 30px;
            color: #fff;
            font-size: 3rem;
            font-weight: 300;
            cursor: pointer;
            line-height: 1;
            transition: color 0.2s;
            z-index: 2;
        }
        .lightbox-close:hover { color: var(--accent); }
        .lightbox-prev,
        .lightbox-next {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            color: #fff;
            font-size: 3rem;
            font-weight: 300;
            cursor: pointer;
            padding: 20px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
            width: 60px; height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.2s, color 0.2s;
            user-select: none;
        }
        .lightbox-prev { left: 20px; }
        .lightbox-next { right: 20px; }
        .lightbox-prev:hover,
        .lightbox-next:hover {
            background: var(--accent);
            color: #fff;
        }
        .lightbox-counter {
            position: absolute;
            bottom: 25px;
            left: 50%;
            transform: translateX(-50%);
            color: #ccc;
            font-size: 0.95rem;
            letter-spacing: 1px;
        }

        /* ---------- ПОЧЕМУ Я ---------- */
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
        }
        .feature-card {
            background: var(--card-bg);
            padding: 35px 30px;
            border-radius: var(--border-radius);
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            border: 1px solid #eee;
            transition: transform 0.3s ease;
        }
        .feature-card:hover { transform: translateY(-5px); }
        .feature-icon {
            font-size: 2rem;
            margin-bottom: 15px;
            display: inline-block;
            background: rgba(255,87,34,0.1);
            padding: 10px;
            border-radius: 12px;
        }
        .feature-card h3 { font-size: 1.3rem; margin-bottom: 10px; }
        .feature-card p { color: var(--text-muted); font-size: 0.95rem; }

        /* ---------- КАК Я РАБОТАЮ ---------- */
        .steps {
            display: flex;
            flex-direction: column;
            gap: 20px;
            max-width: 800px;
            margin: 0 auto;
        }
        .step {
            display: flex;
            gap: 25px;
            align-items: flex-start;
            background: var(--card-bg);
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            transition: transform 0.3s ease;
        }
        .step:hover { transform: translateX(5px); }
        .step-num {
            background: var(--accent);
            color: #fff;
            min-width: 45px;
            height: 45px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            font-size: 1.2rem;
            box-shadow: 0 4px 10px rgba(255,87,34,0.3);
        }
        .step-content h4 { font-size: 1.2rem; margin-bottom: 5px; }
        .step-content p { color: var(--text-muted); font-size: 0.95rem; }
        .step-highlight {
            border: 2px solid var(--accent);
            background: #fffaf8;
        }
        .step-highlight .step-num {
            background: #2e7d32;
            box-shadow: 0 4px 10px rgba(46,125,50,0.3);
        }

        /* ---------- ЦЕНЫ ---------- */
        .pricing-wrapper { display: flex; justify-content: center; }
        .pricing {
            text-align: center;
            background: #fff;
            padding: 60px 40px;
            border-radius: var(--border-radius);
            box-shadow: 0 15px 50px rgba(0,0,0,0.08);
            max-width: 600px;
            width: 100%;
            position: relative;
            border: 2px solid var(--accent);
            overflow: hidden;
            animation: glowPulse 3s ease-in-out infinite;
        }
        @keyframes glowPulse {
            0%, 100% { box-shadow: 0 15px 50px rgba(0,0,0,0.08), 0 0 0 0 rgba(255,87,34,0.4); }
            50%      { box-shadow: 0 15px 50px rgba(0,0,0,0.08), 0 0 30px 5px rgba(255,87,34,0.25); }
        }
        .timer-badge {
            position: absolute;
            top: 0; left: 50%;
            transform: translateX(-50%);
            background: var(--accent);
            color: #fff;
            padding: 8px 20px;
            border-radius: 0 0 15px 15px;
            font-size: 0.9rem;
            font-weight: 600;
            white-space: nowrap;
        }
        .pricing h3 { margin-top: 20px; font-size: 1.5rem; }
        .price-tag {
            font-size: 3.5rem;
            font-weight: 800;
            color: var(--text-main);
            margin: 15px 0;
            line-height: 1;
        }
        .price-old {
            text-decoration: line-through;
            color: #999;
            font-size: 1.8rem;
            margin-right: 15px;
            font-weight: 500;
        }
        .price-note {
            color: var(--text-muted);
            font-size: 1rem;
            margin-bottom: 25px;
        }
        .slots-left {
            font-size: 0.85rem;
            color: var(--accent);
            font-weight: 700;
            margin-bottom: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* ---------- ФИНАЛЬНЫЙ CTA ---------- */
        .final-cta {
            text-align: center;
            background: var(--text-main);
            color: #fff;
            padding: 70px 20px;
            border-radius: var(--border-radius);
            max-width: 900px;
            margin: 0 auto;
            position: relative;
            overflow: hidden;
        }
        .final-cta::before {
            content: '';
            position: absolute;
            top: -50%; left: -50%;
            width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(255,87,34,0.15) 0%, transparent 50%);
            animation: rotate 15s linear infinite;
            pointer-events: none;
        }
        .final-cta h2 { font-size: clamp(1.8rem, 3vw, 2.5rem); margin-bottom: 15px; position: relative; z-index: 1; }
        .final-cta p { color: #ccc; margin-bottom: 30px; font-size: 1.1rem; position: relative; z-index: 1; }
        .final-cta .btn { position: relative; z-index: 1; }

        /* ---------- ФУТЕР ---------- */
        footer {
            text-align: center;
            padding: 50px 0;
            color: var(--text-muted);
            font-size: 0.9rem;
            background: #fff;
            border-top: 1px solid #eee;
            position: relative;
            z-index: 2;
        }
        footer a { color: var(--accent); text-decoration: none; font-weight: 600; }
        footer a:hover { text-decoration: underline; }

        /* ---------- АДАПТИВ ---------- */
        @media (max-width: 768px) {
            .hero { padding: 90px 0 60px; }
            .step { flex-direction: column; text-align: center; align-items: center; }
            .step-num { margin-bottom: 10px; }
            .pricing { padding: 50px 20px; }
            .price-tag { font-size: 2.8rem; }
            .lightbox-prev, .lightbox-next { width: 45px; height: 45px; font-size: 2rem; }
            .lightbox-prev { left: 10px; }
            .lightbox-next { right: 10px; }
        }
    </style>
</head>
<body>

    <!-- HERO С ЧАСТИЦАМИ -->
    <header class="hero">
        <div class="particles" aria-hidden="true">
            <div class="particle"></div><div class="particle"></div><div class="particle"></div>
            <div class="particle"></div><div class="particle"></div><div class="particle"></div>
            <div class="particle"></div><div class="particle"></div><div class="particle"></div>
            <div class="particle"></div>
        </div>
        <div class="container">
            <div class="badge reveal">Более <span class="counter" data-target="500">0</span> обложек нарисовано</div>
            <h1 class="reveal">Превью, которые <span>заставляют кликнуть</span>.</h1>
            <p class="reveal">Профессиональный дизайн обложек для YouTube. 4 года опыта, Photoshop и Blender. Ваш контент будет выглядеть дорого и привлекать больше просмотров.</p>
            <a href="https://t.me/SharpTmin" target="_blank" rel="noopener noreferrer" class="btn btn-pulse reveal">Заказать превью со скидкой</a>
        </div>
    </header>

    <!-- ПОРТФОЛИО -->
    <section id="portfolio">
        <div class="container">
            <h2 class="section-title reveal">Мои работы</h2>
            <p class="section-subtitle reveal">Примеры обложек, которые уже приносят просмотры</p>
            
            <div class="portfolio-grid" id="portfolioGrid">
                <!-- ===== ЛУЧШИЕ 3 РАБОТЫ ===== -->
                <div class="portfolio-item" data-img="https://i.pinimg.com/736x/29/4b/a1/294ba1e75aa443d2e1208ddb58451e9a.jpg">
                    <img src="https://i.pinimg.com/736x/29/4b/a1/294ba1e75aa443d2e1208ddb58451e9a.jpg" alt="Превью 1" loading="lazy">
                </div>
                <div class="portfolio-item" data-img="https://i.pinimg.com/736x/05/7d/e2/057de2352acce0b7c7e272f0bcac5501.jpg">
                    <img src="https://i.pinimg.com/736x/05/7d/e2/057de2352acce0b7c7e272f0bcac5501.jpg" alt="Превью 2" loading="lazy">
                </div>
                <div class="portfolio-item" data-img="https://i.pinimg.com/736x/2b/81/15/2b8115b9734d6f615ea6e810f11c4d32.jpg">
                    <img src="https://i.pinimg.com/736x/2b/81/15/2b8115b9734d6f615ea6e810f11c4d32.jpg" alt="Превью 3" loading="lazy">
                </div>

                <!-- ===== ОСТАЛЬНЫЕ РАБОТЫ (скрыты) ===== -->
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/13/6c/0a/136c0a6af5027c557f8efcbbe3599797.jpg">
                    <img src="https://i.pinimg.com/736x/13/6c/0a/136c0a6af5027c557f8efcbbe3599797.jpg" alt="Превью 4" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/f1/2e/5e/f12e5e371a211d9a2890d0d0354b4442.jpg">
                    <img src="https://i.pinimg.com/736x/f1/2e/5e/f12e5e371a211d9a2890d0d0354b4442.jpg" alt="Превью 5" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/89/9b/73/899b732cfbb60c2c548303a68b4ac3fb.jpg">
                    <img src="https://i.pinimg.com/736x/89/9b/73/899b732cfbb60c2c548303a68b4ac3fb.jpg" alt="Превью 6" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/df/c2/26/dfc2266b9a21a28a0c70d967fcc2c0c1.jpg">
                    <img src="https://i.pinimg.com/736x/df/c2/26/dfc2266b9a21a28a0c70d967fcc2c0c1.jpg" alt="Превью 7" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/9a/68/ea/9a68ea42336de098bc31429f3feb5984.jpg">
                    <img src="https://i.pinimg.com/736x/9a/68/ea/9a68ea42336de098bc31429f3feb5984.jpg" alt="Превью 8" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/7e/cb/43/7ecb4364e9d6dbaf55f110b30e42a6eb.jpg">
                    <img src="https://i.pinimg.com/736x/7e/cb/43/7ecb4364e9d6dbaf55f110b30e42a6eb.jpg" alt="Превью 9" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/ae/43/55/ae4355fbf9137040b212c7ecf33ed201.jpg">
                    <img src="https://i.pinimg.com/736x/ae/43/55/ae4355fbf9137040b212c7ecf33ed201.jpg" alt="Превью 10" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/32/d7/ab/32d7ab069cdf6a6890af6d34dcac54c4.jpg">
                    <img src="https://i.pinimg.com/736x/32/d7/ab/32d7ab069cdf6a6890af6d34dcac54c4.jpg" alt="Превью 11" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/09/3d/d8/093dd8d1437273fc6ff20598a6b94052.jpg">
                    <img src="https://i.pinimg.com/736x/09/3d/d8/093dd8d1437273fc6ff20598a6b94052.jpg" alt="Превью 12" loading="lazy">
                </div>
                <div class="portfolio-item hidden-item" data-img="https://i.pinimg.com/736x/96/c6/f7/96c6f7e88482487142851bef9ad59cf9.jpg">
                    <img src="https://i.pinimg.com/736x/96/c6/f7/96c6f7e88482487142851bef9ad59cf9.jpg" alt="Превью 13" loading="lazy">
                </div>
            </div>

            <!-- Кнопка "Показать все" -->
            <button id="showAllBtn" class="btn btn-secondary reveal">Показать все работы</button>
        </div>
    </section>

    <!-- ЛАЙТБОКС -->
    <div class="lightbox" id="lightbox">
        <span class="lightbox-close" id="lightboxClose">&times;</span>
        <span class="lightbox-prev" id="lightboxPrev">&#10094;</span>
        <img class="lightbox-img" id="lightboxImg" src="" alt="Просмотр работы">
        <span class="lightbox-next" id="lightboxNext">&#10095;</span>
        <div class="lightbox-counter" id="lightboxCounter"></div>
    </div>

    <!-- ПОЧЕМУ Я -->
    <section id="why-me" style="background: #fff;">
        <div class="container">
            <h2 class="section-title reveal">Почему выбирают меня</h2>
            <p class="section-subtitle reveal">Я делаю не просто картинки, а инструмент для роста вашего канала</p>
            <div class="features-grid">
                <div class="feature-card reveal">
                    <span class="feature-icon">🖼️</span>
                    <h3>Опыт 4 года</h3>
                    <p>За это время я нарисовал сотни обложек и знаю, какие визуальные приемы работают лучше всего в разных нишах.</p>
                </div>
                <div class="feature-card reveal">
                    <span class="feature-icon">🧊</span>
                    <h3>3D-элементы (Blender)</h3>
                    <p>Использую 3D-графику для создания уникальных и объемных превью, которые выделяют ваш канал среди конкурентов.</p>
                </div>
                <div class="feature-card reveal">
                    <span class="feature-icon">⚡</span>
                    <h3>Быстро и точно</h3>
                    <p>Ценю ваше время. Черновик — в течение суток после согласования ТЗ. Правки вношу оперативно.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- КАК Я РАБОТАЮ -->
    <section id="process">
        <div class="container">
            <h2 class="section-title reveal">Прозрачный процесс</h2>
            <p class="section-subtitle reveal">Безопасная сделка. Вы видите результат до оплаты</p>
            <div class="steps">
                <div class="step reveal">
                    <div class="step-num">1</div>
                    <div class="step-content">
                        <h4>Брифинг и ТЗ</h4>
                        <p>Вы присылаете мне техническое задание (референсы, текст, пожелания). Мы обсуждаем детали, чтобы я точно понял вашу идею.</p>
                    </div>
                </div>
                <div class="step reveal">
                    <div class="step-num">2</div>
                    <div class="step-content">
                        <h4>Концепт-макет (Черновик)</h4>
                        <p>Я создаю превью в низком разрешении и с защитным водяным знаком. Вы оцениваете композицию и стиль, а ваша уникальная идея остаётся под защитой от копирования. Это честно и безопасно для обеих сторон.</p>
                    </div>
                </div>
                <div class="step reveal">
                    <div class="step-num">3</div>
                    <div class="step-content">
                        <h4>Правки</h4>
                        <p>Вносим корректировки до полного утверждения концепта. Я на связи и оперативно реагирую на ваши замечания.</p>
                    </div>
                </div>
                <div class="step step-highlight reveal">
                    <div class="step-num">✓</div>
                    <div class="step-content">
                        <h4>Оплата только после просмотра</h4>
                        <p><strong>Вы платите только тогда, когда увидели превью и утвердили его.</strong> Да, в черновике будет низкое разрешение и водяной знак — это стандартная практика, чтобы защитить работу от кражи. Но вы на 100% понимаете, что получите. После оплаты отправляю файл в высоком разрешении, без водяных знаков, готовый к публикации.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ЦЕНЫ -->
    <section id="pricing" style="background: #fff;">
        <div class="container">
            <h2 class="section-title reveal">Инвестиция в ваш контент</h2>
            <p class="section-subtitle reveal">Спецпредложение действует ограниченное время</p>
            <div class="pricing-wrapper">
                <div class="pricing reveal">
                    <div class="timer-badge">⏳ Скидка сгорит через <span id="timer">24:00:00</span></div>
                    <h3>Превью для YouTube</h3>
                    <div class="price-tag">
                        <span class="price-old">250 ₽</span> 175 ₽
                    </div>
                    <p class="price-note">
                        Скидка 30% на первый заказ. Я хочу, чтобы вы оценили качество моей работы и вернулись снова.
                    </p>
                    <div class="slots-left">
                        🔥 Осталось 3 места на этой неделе
                    </div>
                    <a href="https://t.me/SharpTmin" target="_blank" rel="noopener noreferrer" class="btn btn-pulse">Заказать превью сейчас</a>
                </div>
            </div>
        </div>
    </section>

    <!-- ФИНАЛЬНЫЙ CTA -->
    <section>
        <div class="container">
            <div class="final-cta reveal">
                <h2>Готовы выделиться?</h2>
                <p>Напишите мне прямо сейчас — обсудим вашу идею и сделаем превью, которое невозможно не кликнуть.</p>
                <a href="https://t.me/SharpTmin" target="_blank" rel="noopener noreferrer" class="btn">Написать в Telegram</a>
            </div>
        </div>
    </section>

    <!-- ФУТЕР -->
    <footer>
        <div class="container">
            <p>© 2026 Превью для YouTube. Все права защищены.</p>
            <p style="margin-top: 10px;">Связаться: <a href="https://t.me/SharpTmin" target="_blank" rel="noopener noreferrer">@SharpTmin</a></p>
        </div>
    </footer>

    <!-- СКРИПТЫ -->
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            // 1. Появление при скролле
            const reveals = document.querySelectorAll('.reveal');
            const revealOnScroll = () => {
                const windowHeight = window.innerHeight;
                const elementVisible = 100;
                reveals.forEach((reveal) => {
                    const elementTop = reveal.getBoundingClientRect().top;
                    if (elementTop < windowHeight - elementVisible) {
                        reveal.classList.add('active');
                    }
                });
            };
            window.addEventListener('scroll', revealOnScroll);
            revealOnScroll();

            // 2. Счётчик цифр
            const counter = document.querySelector('.counter');
            if (counter) {
                const counterObserver = new IntersectionObserver((entries) => {
                    entries.forEach(entry => {
                        if (entry.isIntersecting) {
                            const target = +entry.target.dataset.target;
                            let current = 0;
                            const step = target / 50;
                            const timer = setInterval(() => {
                                current += step;
                                if (current >= target) {
                                    current = target;
                                    clearInterval(timer);
                                }
                                entry.target.textContent = Math.floor(current);
                            }, 30);
                            counterObserver.unobserve(entry.target);
                        }
                    });
                }, { threshold: 0.5 });
                counterObserver.observe(counter);
            }

            // 3. Кнопка "Показать все работы"
            const showAllBtn = document.getElementById('showAllBtn');
            const hiddenItems = document.querySelectorAll('.hidden-item');
            let allShown = false;

            showAllBtn.addEventListener('click', () => {
                if (!allShown) {
                    hiddenItems.forEach((item, i) => {
                        setTimeout(() => {
                            item.classList.add('show');
                        }, i * 80);
                    });
                    showAllBtn.textContent = 'Скрыть работы';
                    allShown = true;
                } else {
                    hiddenItems.forEach(item => item.classList.remove('show'));
                    showAllBtn.textContent = 'Показать все работы';
                    allShown = false;
                    // Плавно прокручиваем к началу портфолио
                    document.getElementById('portfolio').scrollIntoView({ behavior: 'smooth' });
                }
            });

            // 4. Лайтбокс
            const lightbox = document.getElementById('lightbox');
            const lightboxImg = document.getElementById('lightboxImg');
            const lightboxClose = document.getElementById('lightboxClose');
            const lightboxPrev = document.getElementById('lightboxPrev');
            const lightboxNext = document.getElementById('lightboxNext');
            const lightboxCounter = document.getElementById('lightboxCounter');

            let currentImages = [];
            let currentIndex = 0;

            function getAllImages() {
                // Собираем все видимые работы (и скрытые тоже, т.к. они могут быть показаны)
                const allItems = document.querySelectorAll('.portfolio-item');
                const visibleItems = Array.from(allItems).filter(item => {
                    // Включаем только те, что видны (не hidden или hidden.show)
                    return !item.classList.contains('hidden-item') || item.classList.contains('show');
                });
                return visibleItems.map(item => item.dataset.img);
            }

            function openLightbox(index) {
                currentImages = getAllImages();
                currentIndex = index;
                updateLightbox();
                lightbox.classList.add('open');
                document.body.style.overflow = 'hidden';
            }

            function closeLightbox() {
                lightbox.classList.remove('open');
                document.body.style.overflow = '';
            }

            function updateLightbox() {
                lightboxImg.src = currentImages[currentIndex];
                lightboxCounter.textContent = `${currentIndex + 1} / ${currentImages.length}`;
            }

            function showNext() {
                currentIndex = (currentIndex + 1) % currentImages.length;
                updateLightbox();
            }

            function showPrev() {
                currentIndex = (currentIndex - 1 + currentImages.length) % currentImages.length;
                updateLightbox();
            }

            // Открытие при клике на работу
            document.querySelectorAll('.portfolio-item').forEach((item, idx) => {
                item.addEventListener('click', () => {
                    const visibleItems = getAllImages();
                    const imgSrc = item.dataset.img;
                    const index = visibleItems.indexOf(imgSrc);
                    openLightbox(index >= 0 ? index : 0);
                });
            });

            // Управление
            lightboxClose.addEventListener('click', closeLightbox);
            lightboxNext.addEventListener('click', showNext);
            lightboxPrev.addEventListener('click', showPrev);

            // Клик вне картинки закрывает
            lightbox.addEventListener('click', (e) => {
                if (e.target === lightbox) closeLightbox();
            });

            // Клавиатура
            document.addEventListener('keydown', (e) => {
                if (!lightbox.classList.contains('open')) return;
                if (e.key === 'Escape') closeLightbox();
                if (e.key === 'ArrowRight') showNext();
                if (e.key === 'ArrowLeft') showPrev();
            });
        });

        // 5. Таймер
        function startTimer() {
            let hours = 23, minutes = 59, seconds = 59;
            const timerElement = document.getElementById('timer');
            setInterval(() => {
                seconds--;
                if (seconds < 0) { seconds = 59; minutes--;
                    if (minutes < 0) { minutes = 59; hours--;
                        if (hours < 0) { hours = 23; minutes = 59; seconds = 59; }
                    }
                }
                const format = (num) => num < 10 ? '0' + num : num;
                timerElement.textContent = `${format(hours)}:${format(minutes)}:${format(seconds)}`;
            }, 1000);
        }
        startTimer();
    </script>
</body>
</html>
