<%@ page import="java.sql.*" %>
<%
    String name = request.getParameter("name");
    String password = request.getParameter("password");

    boolean isValidUser = false;

    if (name != null && password != null) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {     
            // Load JDBC driver
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Establish database connection
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "manager");

            // Use Prepared Statement with correct column names
            String query = "SELECT * FROM movies WHERE LOWER(puname) = LOWER(?) AND ppwd = ?";
            ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, password); // Consider hashing for production

            rs = ps.executeQuery();

            if (rs.next()) {
                isValidUser = true;
            }

        } catch (Exception e) {
            out.print("<h1 style='text-align:center;color:red;'>Error: " + e.getMessage() + "</h1>");
        } finally {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        }
    }

    if (isValidUser) {
        out.print("<h1 style='text-align:center;color:white;'>Log In Successfully as " + name + "</h1>");
        session.setAttribute("user", name);
%>
        <jsp:include page="profile.html"></jsp:include>
<%
    } else {
        out.print("<h1 style='text-align:center;color:red;'>Invalid Username or Password</h1>");
%>
        <jsp:include page="index.html"></jsp:include>
<%
    }
%>
