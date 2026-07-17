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
public class EditAccountHolderServlet extends HttpServlet {
@EJB
private AccountHolderFacadeLocal ahfl;
    
   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id=Long.parseLong(request.getParameter("id"));
        String cellNo=request.getParameter("cellNo");
        
        
        AccountHolder ah=createHolder(id, cellNo);
        ahfl.edit(ah);
        
        request.setAttribute("id", id);
        request.setAttribute("cellNo", cellNo);
        
        RequestDispatcher disp=request.getRequestDispatcher("edit_ac_outcome.jsp");
        disp.forward(request, response);
        
    }
    private AccountHolder createHolder(long id, String cellNo){
        AccountHolder ah=ahfl.find(id);
       
        ah.setCellNo(cellNo);
        return ah;
    }
}
