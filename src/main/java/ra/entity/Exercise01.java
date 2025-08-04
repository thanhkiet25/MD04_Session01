package ra.entity;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;


@WebServlet(name = "Exercise01", value = "/exercise01")
public class Exercise01  extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy HH-mm-ss");
        request.setAttribute("time", LocalDateTime.now().format(formatter));
        request.getRequestDispatcher("/WEB-INF/exercise01.jsp").forward(request, response);
        System.out.println("🚀 Exercise01 servlet chạy OK!");
    }
}
