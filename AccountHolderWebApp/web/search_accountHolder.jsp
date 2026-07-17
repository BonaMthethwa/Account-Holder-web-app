<%-- 
    Document   : search_accountHolder
    Created on : 01 May 2024, 12:34:39 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Account Holder Page</title>
    </head>
    <body>
        <h1>Search Account Holder</h1>
        <p>
            Please enter the id of the account holder
        </p>
        <form action="SearchAccountHolderServlet.do" method="POST">
            <table>
                 <tr>
                    <td>Id: </td>
                    <td><input type="text" name="id"></td>
                </tr>
                 <tr>
                    <td></td>
                    <td><input type="submit" value="SEARCH ACCOUNT HOLDER"></td>
                </tr>
            </table>
        </form>
    </body>
</html>
