<jsp:include page="index.html" />
<br>
<%
session.removeAttribute("user");
out.println("logout successfully");
%>