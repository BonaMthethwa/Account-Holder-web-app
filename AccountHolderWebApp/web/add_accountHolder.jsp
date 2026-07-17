<%-- 
    Document   : add_accountHolder
    Created on : 01 May 2024, 12:27:56 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Account HolderPage</title>
    </head>
    <body>
        <h1>Add Account Holder</h1>
        <p>
            Please fill the below form:
        </p>
        <form action="AddAccountHolderServelet.do" method="POST">
            <table>
                <tr>
                    <td>Id: </td>
                    <td><input type="text" name="id"></td>
                </tr>
                <tr>
                    <td>Full Name: </td>
                    <td><input type="text" name="name" required=""></td>
                </tr>
                <tr>
                    <td>Street </td>
                    <td><input type="text" name="street"></td>
                </tr>
                <tr>
                    <td>City: </td>
                    <td><input type="text" name="city"></td>
                </tr>
                 <tr>
                    <td>Code: </td>
                    <td><input type="text" name="code"></td>
                </tr>
                 <tr>
                    <td>Cellphone Number: </td>
                    <td><input type="text" name="number"></td>
                </tr>
                 <tr>
                    <td>Email </td>
                    <td><input type="text" name="email"></td>
                </tr>
                 <tr>
                    <td>Balance: R </td>
                    <td><input type="text" name="balance"></td>
                </tr>
                 <tr>
                    <td></td>
                    <td><input type="submit" value="ADD ACCOUNT HOLDER"></td>
                </tr>
            </table>
        </form>
    </body>
</html>
