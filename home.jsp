<%@ page import="java.sql.*" %>
<%
    String uname = (String) session.getAttribute("user");
    out.print(uname);

    if (uname != null) {
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "manager");

            // Use correct column puname for username
            pst = con.prepareStatement("select * from movies where puname=?");
            pst.setString(1, uname);

            rs = pst.executeQuery();

            out.print("<html>");
            out.print("<body>");
            out.print("<form action='logout.jsp'><div class='logout'><button type='submit'>Logout</button></div></form>");
            out.print("<h1 style='font-family: fantasy;font-weight: 100;text-align: center;'>My Profile</h1>");
            out.print("<container class='pro'>");
            out.print("<table border='5'>");

            while (rs.next()) {
                out.print("<tr>");
                out.print("<th>Name</th>");
                out.print("<td>" + rs.getString("pname") + "</td>");
                out.print("</tr>");

                out.print("<tr>");
                out.print("<th>Username</th>");
                out.print("<td>" + rs.getString("puname") + "</td>");
                out.print("</tr>");

                out.print("<tr>");
                out.print("<th>Password</th>");
                out.print("<td>" + rs.getString("ppwd") + "</td>");
                out.print("</tr>");

                out.print("<tr>");
                out.print("<th>Gender</th>");
                out.print("<td>" + rs.getString("pgender") + "</td>");
                out.print("</tr>");

                out.print("<tr>");
                out.print("<th>Address</th>");
                out.print("<td>" + rs.getString("paddr") + "</td>");
                out.print("</tr>");

                out.print("<tr>");
                out.print("<th>Phone Number</th>");
                out.print("<td>" + rs.getString("pphno") + "</td>");
                out.print("</tr>");
            }

            out.print("</table>");
%>
<style>
    table {
        height: max-content;
        width: 30%;
        margin-top: 5%;
        margin-left: 35%;
        border-spacing: 40px;
        color: rgb(14, 220, 235);
        background-color: rgba(128, 128, 128, 0.508);
        backdrop-filter: blur(15px);
    }

    tr {
        padding: 20px;
    }

    h1 {
        margin-top: 10%;
        color: coral;
    }

    .pro {
        box-sizing: border-box;
        color: white;
    }

    body {
        background-image: url("download1.jpeg");
        background-size: cover;
    }

    .logout {
        width: 30px;
        border-radius: 20px;
        margin-left: 90%;
    }
</style>
<%
            out.print("</container>");
            out.print("</body>");
            out.print("</html>");

        } catch (Exception e) {
            out.print(e);
        } finally {
            if (rs != null)
                rs.close();
            if (pst != null)
                pst.close();
            if (con != null)
                con.close();
        }
    } else {
        out.print("<center/><h1>Please Login First</h1>");
%>
<form action="html.html">
    <button type="submit" class="home">Home</button>
</form>
<form action="index.html">
    <button type="submit" class="login">Login</button>
</form>
<style>
    .home {
        background-color: rgb(205, 205, 229);
        height: 30px;
        width: 70px;
        border-radius: 30px;
    }

    .login {
        background-color: rgb(205, 205, 229);
        height: 30px;
        width: 70px;
        border-radius: 30px;
    }

    .login:hover {
        transform: scale(1.05);
    }
</style>
<%
    }
%>
