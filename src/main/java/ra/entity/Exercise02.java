package ra.entity;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "Exercise02",value = "/exercise02")
public class Exercise02 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest rqs, HttpServletResponse rsp)
            throws ServletException, IOException{
rqs.setAttribute("id",1);
rqs.setAttribute("name","kiet");
rqs.setAttribute("email","thanhkiet2525@gmail.com");
rqs.setAttribute("age","24");
rqs.getRequestDispatcher("/WEB-INF/exercise02.jsp").forward(rqs,rsp);
    }
}
