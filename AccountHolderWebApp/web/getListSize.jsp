<%-- 
    Document   : getListSize
    Created on : 01 May 2024, 12:41:22 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get List Size Of Account Holders Page</title>
    </head>
    <body>
        <h1>Get List Size Of account Holders</h1>
        <p>
            Click the button to view the list size
        </p>
        <form action="getListSizeServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET LIST SIZE "></td>
                </tr>
            </table>
        </form>
    </body>
</html>
