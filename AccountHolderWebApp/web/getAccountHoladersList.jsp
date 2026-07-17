<%-- 
    Document   : getAccountHoladersList
    Created on : 01 May 2024, 12:44:13 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Account Holders List Page</title>
    </head>
    <body>
        <h1>Get Account Holders List</h1>
        <p>
            Click the button to view the list of account holders:
        </p>
        <form action="getAccountHoldersListServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET ACCOUNT HOLDERS LIST"></td>
                </tr>
            </table>
    </body>
</html>
