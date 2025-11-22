package com.property;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class PropertyServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try (Connection con = DBConnection.getConnection()) {

            if ("add".equals(action)) {
                String title = request.getParameter("title");
                String address = request.getParameter("address");
                String rent = request.getParameter("rent");
                String desc = request.getParameter("description");
                


                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO properties(title,address,rent_price,description) VALUES(?,?,?,?)");
                ps.setString(1, title);
                ps.setString(2, address);
                ps.setDouble(3, Double.parseDouble(rent));
                ps.setString(4, desc);
                
                ps.executeUpdate();
                response.sendRedirect("view_properties.jsp");

            } else if ("update".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String title = request.getParameter("title");
                String address = request.getParameter("address");
                String desc = request.getParameter("description");
                String rent = request.getParameter("rent");
               
                PreparedStatement ps = con.prepareStatement
                    ("UPDATE properties SET title=?, address=?, rent_price=?, description=? WHERE id=?");
                ps.setString(1, title);
                ps.setString(2, address);
                ps.setDouble(3, Double.parseDouble(rent));
                ps.setString(4, desc);
                ps.setInt(5, id);
                
                ps.executeUpdate();
                response.sendRedirect("view_properties.jsp");

            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                PreparedStatement ps = con.prepareStatement("DELETE FROM properties WHERE id=?");
                ps.setInt(1, id);
                ps.executeUpdate();
                response.sendRedirect("view_properties.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
