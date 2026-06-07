package conn.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import conn.model.dataDAO;
import conn.model.dataDTO;
import conn.model.memberDAO;
import conn.model.memberDTO;

/**
 * Servlet implementation class DataMemory
 */
@WebServlet("/DataMemory")
public class DataMemory extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#service(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setCharacterEncoding("UTF-8");
				
		memberDAO dao = new memberDAO();
		memberDTO dto =dao.select();
		HttpSession session = request.getSession();
		session.setAttribute("user", dto);
		
		response.sendRedirect("home.jsp");
	}

}
