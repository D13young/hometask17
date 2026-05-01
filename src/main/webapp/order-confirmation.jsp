<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Заказ подтвержден</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
        }
        body {
            background: linear-gradient(135deg, #43a047, #2e7d32);
            min-height: 100vh;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            max-width: 600px;
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            padding: 40px;
            text-align: center;
        }
        .success-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
        h1 {
            color: #2e7d32;
            margin-bottom: 10px;
        }
        .order-number {
            font-size: 24px;
            font-weight: bold;
            color: #d32f2f;
            margin: 20px 0;
            padding: 15px;
            background: #fff3f0;
            border-radius: 8px;
        }
        .order-details {
            text-align: left;
            margin: 30px 0;
            padding: 20px;
            background: #f5f5f5;
            border-radius: 8px;
        }
        .detail-row {
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid #eee;
        }
        .detail-label {
            font-weight: bold;
            color: #555;
            display: inline-block;
            min-width: 150px;
        }
        .total-price {
            font-size: 28px;
            font-weight: bold;
            color: #d32f2f;
            margin: 20px 0;
        }
        .back-btn {
            background: #2e7d32;
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">✅</div>
        <h1>Заказ успешно оформлен!</h1>
        <p>Спасибо за ваш заказ. Мы свяжемся с вами в ближайшее время.</p>

        <div class="order-number">
            📋 Номер заказа: #${orderNumber}
        </div>

        <div class="order-details">
            <div class="detail-row">
                <span class="detail-label">🍕 Пицца:</span>
                <span>${pizzaType}</span>
            </div>

            <c:if test="${not empty toppings}">
            <div class="detail-row">
                <span class="detail-label">🥗 Топпинги:</span>
                <span><c:forEach items="${toppings}" var="topping" varStatus="status">
                    ${topping}${!status.last ? ', ' : ''}
                </c:forEach></span>
            </div>
            </c:if>

            <c:if test="${not empty base}">
            <div class="detail-row">
                <span class="detail-label">🍞 Основа:</span>
                <span>${base}</span>
            </div>
            </c:if>

            <c:if test="${not empty sauce}">
            <div class="detail-row">
                <span class="detail-label">🥫 Соус:</span>
                <span>${sauce}</span>
            </div>
            </c:if>

            <c:if test="${not empty customIngredients}">
            <div class="detail-row">
                <span class="detail-label">🥘 Ингредиенты:</span>
                <span><c:forEach items="${customIngredients}" var="ing" varStatus="status">
                    ${ing}${!status.last ? ', ' : ''}
                </c:forEach></span>
            </div>
            </c:if>

            <div class="detail-row">
                <span class="detail-label">👤 Имя:</span>
                <span>${customerName}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">📞 Телефон:</span>
                <span>${phone}</span>
            </div>

            <c:if test="${not empty email}">
            <div class="detail-row">
                <span class="detail-label">📧 Email:</span>
                <span>${email}</span>
            </div>
            </c:if>

            <div class="detail-row">
                <span class="detail-label">📍 Адрес:</span>
                <span>${address}</span>
            </div>
        </div>

        <div class="total-price">
            💰 Итого к оплате: ${totalPrice} ₽
        </div>

        <a href="index.jsp" class="back-btn">🔙 Сделать новый заказ</a>
    </div>
</body>
</html>