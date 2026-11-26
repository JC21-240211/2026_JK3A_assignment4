
package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import api.GeminiClient;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String query = request.getParameter("query");

        if (query == null || query.isBlank()) {
            response.sendRedirect("TopPage.jsp");
            return;
        }

        try {
        	String result = GeminiClient.classify(query);

        	switch (result) {
            case "概略":
                response.sendRedirect("overview.jsp");
                break;

            case "メニュー":
                response.sendRedirect("menu.jsp");
                break;

            case "通販":
                response.sendRedirect("shop.jsp");
                break;

            default:
                response.sendRedirect("TopPage.jsp");
                break;
        }
            

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new ServletException(e);

        } catch (IOException e) {
            throw new ServletException(e);
        }
    }
}
