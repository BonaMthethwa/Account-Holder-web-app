<%-- 
    Document   : remove_accountHolder
    Created on : 01 May 2024, 12:39:35 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Remove Account Holder Page</title>
    </head>
    <body>
        <h1>Remove Account Holder</h1>
        <p>
            Please enter id of account holder you want to remove:
        </p>
         <form action="RemoveAccountHolderServlet.do" method="POST">
            <table>
                 <tr>
                    <td>Id: </td>
                    <td><input type="text" name="id"></td>
                </tr>
                 <tr>
                    <td></td>
                    <td><input type="submit" value="REMOVE ACCOUNT HOLDER"></td>
                </tr>
            </table>
        </form>
    </body>
</html>
