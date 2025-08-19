<%@ page import="java.sql.*" %>
<%
		
		String pname=request.getParameter("name");
		String puname=request.getParameter("uname");
		String ppwd=request.getParameter("password");
		String pgender=request.getParameter("gender");
		String paddr=request.getParameter("address");
		long pphno=Long.parseLong(request.getParameter("phone"));
        
		try
		{
				Class.forName("oracle.jdbc.driver.OracleDriver");
				Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","manager");
				
				String sql="insert into movies values(?,?,?,?,?,?)";
				PreparedStatement pst=con.prepareStatement(sql);
				pst.setString(1,pname);
				pst.setString(2,puname);
				pst.setString(3,ppwd);
				pst.setString(4,pgender);
				pst.setString(5,paddr);
				pst.setLong(6,pphno);

				
				pst.executeUpdate();

				out.print("<b>Movie Registration Successful</b><br><br>");
                out.print("<b>Thank you for registering!</b> <a href='index.html'>Click here to login page</a>");

				con.close();
		}
		catch(Exception e)
		{
			out.print(e);
		}

%>
