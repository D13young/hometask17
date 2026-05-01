package ru.hometask.pizza;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Arrays;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String pizzaType = request.getParameter("pizzaType");
        String customerName = request.getParameter("customerName");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        String[] toppings = request.getParameterValues("toppings");
        String base = request.getParameter("base");
        String sauce = request.getParameter("sauce");
        String[] customIngredients = request.getParameterValues("customIngredients");

        int totalPrice = calculatePrice(pizzaType, toppings, customIngredients);

        request.setAttribute("pizzaType", pizzaType);
        request.setAttribute("customerName", customerName);
        request.setAttribute("phone", phone);
        request.setAttribute("email", email);
        request.setAttribute("address", address);
        request.setAttribute("toppings", toppings);
        request.setAttribute("base", base);
        request.setAttribute("sauce", sauce);
        request.setAttribute("customIngredients", customIngredients);
        request.setAttribute("totalPrice", totalPrice);
        request.setAttribute("orderNumber", (int)(Math.random() * 9000) + 1000);

        request.getRequestDispatcher("/order-confirmation.jsp").forward(request, response);
    }

    private int calculatePrice(String pizzaType, String[] toppings, String[] customIngredients) {
        int price = 0;

        switch (pizzaType) {
            case "Маргарита": price = 350; break;
            case "Четыре сыра": price = 420; break;
            case "Капричоза": price = 450; break;
            case "Гавайская": price = 390; break;
            case "Собственная пицца": price = 300; break;
        }

        if (toppings != null) {
            price += toppings.length * 50;
        }

        if (customIngredients != null) {
            price += customIngredients.length * 40;
        }

        return price;
    }
}