/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.bl.AccountHolderFacadeLocal;
import za.ac.tut.entities.AccountHolder;

/**
 *
 * @author User
 */
public class RemoveAccountHolderServlet extends HttpServlet {
@EJB
private AccountHolderFacadeLocal ahfl;
  
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id=Long.parseLong(request.getParameter("id"));
        
        AccountHolder ah=createHolder(id);
        ahfl.remove(ah);
        request.setAttribute("accountHolder", ah);
        
        RequestDispatcher disp=request.getRequestDispatcher("remove_ac_outcome.jsp");
        disp.forward(request, response);
        
    }
    private AccountHolder createHolder(Long id){
        AccountHolder ah= new AccountHolder();
        ah.setId(id);
        return ah;
    }
}
