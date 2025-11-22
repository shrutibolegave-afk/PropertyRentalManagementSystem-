<%@ page import="java.sql.*" %>
<%@ page import="com.property.DBConnection" %>

<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM properties WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<form action="PropertyServlet" method="post">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
    <h2>Edit Property</h2>
    Title: <input type="text" name="title" value="<%= rs.getString("title") %>"><br><br>
    Address: <input type="text" name="address" value="<%= rs.getString("address") %>"><br><br>
    Rent: <input type="number" name="rent" value="<%= rs.getDouble("rent_price") %>"><br><br>
    Description: <input type="text" name="description" value="<%= rs.getString("description") %>"><br><br>
    <input type="submit" value="Update Property">
</form>
<a href="view_properties.jsp">Back to List</a>
