<%@ page import="java.sql.*" %>
<%@ page import="com.property.DBConnection" %>

<h2>Property List</h2>
<a href="add_property.jsp">Add New Property</a>
<br><br>

<table border="1">
<tr>
    <th>ID</th><th>Title</th><th>Address</th><th>Rent</th><th>Description</th><th>Action</th>
</tr>

<%
try (Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement("SELECT * FROM properties");
    ResultSet rs = ps.executeQuery();
    while (rs.next()) {
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("address") %></td>
    <td><%= rs.getDouble("rent_price") %></td>
    <td><%= rs.getString("description") %></td>
    <td>
        <form action="edit_property.jsp" method="get" style="display:inline;">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
            <input type="submit" value="Edit">
        </form>
        <form action="PropertyServlet" method="post" style="display:inline;">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
            <input type="submit" value="Delete">
        </form>
    </td>
</tr>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>
</table>
