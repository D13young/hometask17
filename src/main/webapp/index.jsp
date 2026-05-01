<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Заказ Пиццы</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
        }
        body {
            background: linear-gradient(135deg, #ff6b35, #f7931e);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        .header {
            background: #d32f2f;
            color: white;
            padding: 25px;
            text-align: center;
        }
        .header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
        }
        .tabs {
            display: flex;
            background: #f5f5f5;
        }
        .tab {
            flex: 1;
            padding: 15px;
            text-align: center;
            cursor: pointer;
            border: none;
            background: transparent;
            font-size: 16px;
            font-weight: bold;
            transition: all 0.3s;
        }
        .tab.active {
            background: white;
            color: #d32f2f;
            border-bottom: 3px solid #d32f2f;
        }
        .tab-content {
            display: none;
            padding: 30px;
        }
        .tab-content.active {
            display: block;
        }
        .pizza-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .pizza-card {
            border: 2px solid #eee;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }
        .pizza-card:hover, .pizza-card.selected {
            border-color: #d32f2f;
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(211, 47, 47, 0.2);
        }
        .pizza-card.selected {
            background: #fff3f0;
        }
        .pizza-icon {
            font-size: 60px;
            margin-bottom: 10px;
        }
        .pizza-name {
            font-weight: bold;
            font-size: 18px;
            margin-bottom: 5px;
        }
        .pizza-price {
            color: #d32f2f;
            font-size: 20px;
            font-weight: bold;
        }
        .toppings-section {
            margin: 30px 0;
        }
        .toppings-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }
        .topping-item {
            display: flex;
            align-items: center;
            padding: 12px;
            border: 1px solid #eee;
            border-radius: 8px;
            cursor: pointer;
        }
        .topping-item input {
            margin-right: 10px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
        }
        .form-group input:focus, .form-group textarea:focus {
            outline: none;
            border-color: #d32f2f;
        }
        .submit-btn {
            background: #d32f2f;
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            transition: background 0.3s;
        }
        .submit-btn:hover {
            background: #b71c1c;
        }
        .constructor-area {
            background: #f9f9f9;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
        }
        .constructor-preview {
            text-align: center;
            padding: 30px;
            border: 2px dashed #ccc;
            border-radius: 10px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🍕 Пицца Онлайн</h1>
            <p>Закажите вкусную пиццу с доставкой на дом</p>
        </div>

        <div class="tabs">
            <button class="tab active" onclick="openTab('ready')">Готовые пиццы</button>
            <button class="tab" onclick="openTab('custom')">Конструктор пиццы</button>
        </div>

        <form action="order" method="post">
            <div id="ready" class="tab-content active">
                <h3>Выберите пиццу:</h3>
                <div class="pizza-grid">
                    <div class="pizza-card" onclick="selectPizza(this, 'Маргарита', 350)">
                        <div class="pizza-icon">🍕</div>
                        <div class="pizza-name">Маргарита</div>
                        <div class="pizza-ingredients">Томатный соус, моцарелла, базилик</div>
                        <div class="pizza-price">350 ₽</div>
                        <input type="radio" name="pizzaType" value="Маргарита" hidden>
                    </div>

                    <div class="pizza-card" onclick="selectPizza(this, 'Четыре сыра', 420)">
                        <div class="pizza-icon">🧀</div>
                        <div class="pizza-name">Четыре сыра</div>
                        <div class="pizza-ingredients">Моцарелла, пармезан, горгонзола, чеддер</div>
                        <div class="pizza-price">420 ₽</div>
                        <input type="radio" name="pizzaType" value="Четыре сыра" hidden>
                    </div>

                    <div class="pizza-card" onclick="selectPizza(this, 'Капричоза', 450)">
                        <div class="pizza-icon">🥓</div>
                        <div class="pizza-name">Капричоза</div>
                        <div class="pizza-ingredients">Ветчина, грибы, маслины, сыр</div>
                        <div class="pizza-price">450 ₽</div>
                        <input type="radio" name="pizzaType" value="Капричоза" hidden>
                    </div>

                    <div class="pizza-card" onclick="selectPizza(this, 'Гавайская', 390)">
                        <div class="pizza-icon">🍍</div>
                        <div class="pizza-name">Гавайская</div>
                        <div class="pizza-ingredients">Курица, ананас, сыр, соус</div>
                        <div class="pizza-price">390 ₽</div>
                        <input type="radio" name="pizzaType" value="Гавайская" hidden>
                    </div>
                </div>

                <div class="toppings-section">
                    <h3>Дополнительные топпинги (+50 ₽ каждый):</h3>
                    <div class="toppings-grid">
                        <div class="topping-item">
                            <input type="checkbox" name="toppings" value="Оливки" id="olives">
                            <label for="olives">🫒 Оливки</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="toppings" value="Каперсы" id="capers">
                            <label for="capers">🌿 Каперсы</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="toppings" value="Дополнительный сыр" id="extracheese">
                            <label for="extracheese">🧀 Дополнительный сыр</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="toppings" value="Халапеньо" id="jalapeno">
                            <label for="jalapeno">🌶️ Халапеньо</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="toppings" value="Грибы" id="mushrooms">
                            <label for="mushrooms">🍄 Грибы</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="toppings" value="Бекон" id="bacon">
                            <label for="bacon">🥓 Бекон</label>
                        </div>
                    </div>
                </div>
            </div>

            <div id="custom" class="tab-content">
                <h3>🛠️ Создайте свою пиццу</h3>

                <div class="constructor-area">
                    <div class="constructor-preview">
                        <h3>Ваш рецепт пиццы</h3>
                        <p>Выберите ингредиенты ниже</p>
                    </div>

                    <h4>Основа:</h4>
                    <div class="toppings-grid">
                        <div class="topping-item">
                            <input type="radio" name="base" value="Тонкое тесто" id="thin">
                            <label for="thin">Тонкое тесто</label>
                        </div>
                        <div class="topping-item">
                            <input type="radio" name="base" value="Толстое тесто" id="thick">
                            <label for="thick">Толстое тесто</label>
                        </div>
                    </div>

                    <h4 style="margin-top: 20px;">Соус:</h4>
                    <div class="toppings-grid">
                        <div class="topping-item">
                            <input type="radio" name="sauce" value="Томатный" id="tomato">
                            <label for="tomato">Томатный</label>
                        </div>
                        <div class="topping-item">
                            <input type="radio" name="sauce" value="Сливочный" id="cream">
                            <label for="cream">Сливочный</label>
                        </div>
                        <div class="topping-item">
                            <input type="radio" name="sauce" value="Барбекю" id="bbq">
                            <label for="bbq">Барбекю</label>
                        </div>
                    </div>

                    <h4 style="margin-top: 20px;">Ингредиенты:</h4>
                    <div class="toppings-grid">
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Моцарелла">
                            <label>🧀 Моцарелла</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Пепперони">
                            <label>🌭 Пепперони</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Ветчина">
                            <label>🥓 Ветчина</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Грибы">
                            <label>🍄 Грибы</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Оливки">
                            <label>🫒 Оливки</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Ананасы">
                            <label>🍍 Ананасы</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Курица">
                            <label>🍗 Курица</label>
                        </div>
                        <div class="topping-item">
                            <input type="checkbox" name="customIngredients" value="Лук">
                            <label>🧅 Лук</label>
                        </div>
                    </div>
                    <input type="hidden" name="pizzaType" value="Собственная пицца">
                </div>
            </div>

            <div style="padding: 0 30px 30px;">
                <h3>Контактные данные для доставки:</h3>

                <div class="form-group">
                    <label>Ваше имя *</label>
                    <input type="text" name="customerName" required placeholder="Введите ваше имя">
                </div>

                <div class="form-group">
                    <label>Телефон *</label>
                    <input type="tel" name="phone" required placeholder="+7 (XXX) XXX-XX-XX">
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" placeholder="email@example.com">
                </div>

                <div class="form-group">
                    <label>Адрес доставки *</label>
                    <textarea name="address" required rows="3" placeholder="Город, улица, дом, квартира"></textarea>
                </div>

                <button type="submit" class="submit-btn">✅ Оформить заказ</button>
            </div>
        </form>
    </div>

    <script>
        function openTab(tabName) {
            document.querySelectorAll('.tab-content').forEach(el => el.classList.remove('active'));
            document.querySelectorAll('.tab').forEach(el => el.classList.remove('active'));
            document.getElementById(tabName).classList.add('active');
            event.target.classList.add('active');
        }

        function selectPizza(card, name, price) {
            document.querySelectorAll('.pizza-card').forEach(el => el.classList.remove('selected'));
            card.classList.add('selected');
            card.querySelector('input').checked = true;
        }
    </script>
</body>
</html>