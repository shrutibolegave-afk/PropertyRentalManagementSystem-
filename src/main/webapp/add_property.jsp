<form action="PropertyServlet" method="post">
    <input type="hidden" name="action" value="add">
    <h2>Add New Property</h2>
    Title: <input type="text" name="title" required><br><br>
    Address: <input type="text" name="address" required><br><br>
    Rent: <input type="number" name="rent" required><br><br>
    Description: <input type="text" name="description"><br><br>
    <input type="submit" value="Add Property">
</form>

<a href="view_properties.jsp">View All Properties</a>
