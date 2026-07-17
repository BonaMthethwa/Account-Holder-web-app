<%-- 
    Document   : edit_accountHolder
    Created on : 01 May 2024, 12:37:16 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Account Holder Page</title>
    </head>
    <body>
        <h1>Edit Account Holder</h1>
        <p>
            Please fill out the required form below:
        </p>
         <form action="EditAccountHolderServlet.do" method="POST">
            <table>
                 <tr>
                    <td>Id: </td>
                    <td><input type="text" name="id"></td>
                </tr>
                <tr>
                    <td>Cellphone Number: </td>
                    <td><input type="text" name="number"></td>
                </tr>
                 <tr>
                    <td></td>
                    <td><input type="submit" value="EDIT ACCOUNT HOLDER"></td>
                </tr>
            </table>
        </form>
    </body>
</html>
