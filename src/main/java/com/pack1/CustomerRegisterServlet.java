package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/creg")
public class CustomerRegisterServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		CustomerBean bean=new CustomerBean();
		
		bean.setC_uname(req.getParameter("cuname"));
		bean.setC_pword(req.getParameter("cpword"));
		bean.setC_fname(req.getParameter("cfname"));
		bean.setC_lname(req.getParameter("clname"));
		bean.setC_addr(req.getParameter("caddr"));
		bean.setC_mid(req.getParameter("cmid"));
		bean.setC_phno(req.getParameter("cphno"));
		
		CustomerRegisterDAO DAO_obj=new CustomerRegisterDAO();
		int rowCount=DAO_obj.insert_NewUserRecord(bean);
		
		if(rowCount==0)
		{
			req.setAttribute("msg", "Customer Record Not Inserted in the Database");
			req.getRequestDispatcher("CustomerRegister.html").forward(req, res);
		}
		else
		{
			req.setAttribute("msg", "Customer Record Inserted in the Database");
			req.getRequestDispatcher("CustomerRegister.jsp").forward(req, res);
		}
	}
}
