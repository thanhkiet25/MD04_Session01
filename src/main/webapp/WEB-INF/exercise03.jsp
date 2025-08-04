<%--
  Created by IntelliJ IDEA.
  User: thanh
  Date: 2025/08/04
  Time: 21:19
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="ra.entity.Customer" %>

<html>
<head>
    <title></title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border: 1px solid #ddd;
            border-collapse: collapse;
            border-radius: 8px;


        }
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:hover {
            background-color: #a15353;
        }
        img {
            border-radius: 50%; //
            border: 2px solid black; /
        }
    </style>
</head>
<body>
<table>
    <tr>
        <th>STT</th>
        <th>NAME</th>
        <th>DATE OF BIRTH</th>
        <th>ADDRESS</th>
        <th>IMAGE</th>
    </tr>
    <%
        List<Customer> customers = (List<Customer>) request.getAttribute("customers");
        if (customers != null) {
            int index = 1;
            for (Customer customer : customers) {
    %>
    <tr>
        <td><%= index++ %>
        </td>
        <td><%= customer.getName() %>
        </td>
        <td><%= customer.getBirthday() %>
        </td>
        <td><%= customer.getAddress() %>
        </td>
        <td><img width="100" height="100" src="<%= customer.getImages() %>" alt=""></td>
    </tr>
    <%
        }
    } else {
    %>
    <tr>
        <td colspan="5" style="text-align: center;">No customers found.</td>
    </tr>
    <%
        }
    %>
</table>
</body>
</html>
