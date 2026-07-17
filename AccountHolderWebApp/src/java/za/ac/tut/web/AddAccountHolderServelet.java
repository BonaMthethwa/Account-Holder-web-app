/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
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
public class AddAccountHolderServelet extends HttpServlet {
@EJB
  private AccountHolderFacadeLocal ahfl; 
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id=Long.parseLong(request.getParameter("id"));
        String name=request.getParameter("name");
        String street=request.getParameter("street");
        String city=request.getParameter("city");
        String code=request.getParameter("code");
        String cellNo=request.getParameter("number");
        String email=request.getParameter("email");
        double balance=Double.parseDouble(request.getParameter("balance"));
        
        AccountHolder ah=createAccountHolder(id, name, street, city, code, cellNo, email, balance);
        ahfl.create(ah);
        request.setAttribute("name", name);
        
        RequestDispatcher disp=request.getRequestDispatcher("add_ac_outcome.jsp");
        disp.forward(request, response);
    }
    private AccountHolder createAccountHolder(Long id,String name,String street,String city,String code,String cellNo,String email,double balance){
        AccountHolder ah=new AccountHolder();
        ah.setId(id);
        ah.setFullName(name);
        ah.setStreet(street);
        ah.setCity(city);
        ah.setCellNo(cellNo);
        ah.setEmail(email);
        ah.setBalance(balance);
        ah.setCreationDate(new Date());
        
        return ah;
    }

}
