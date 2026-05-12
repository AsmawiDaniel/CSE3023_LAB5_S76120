/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package com.lab.controller;

import com.lab.bean.Employee;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "PayrollServlet", urlPatterns = {"/PayrollServlet"})
public class PayrollServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Create and populate the list with at least 5 employees
        List<Employee> list = new ArrayList<>();
        list.add(new Employee(101, "Ahmad", 3500.0));
        list.add(new Employee(102, "Siti", 2800.0));
        list.add(new Employee(103, "Ravi", 4200.0));
        list.add(new Employee(104, "Mei Ling", 2500.0));
        list.add(new Employee(105, "Sarah", 3100.0));

        // Share the list with the JSP
        request.setAttribute("employeeList", list);

        // Forward the request to the view file
        request.getRequestDispatcher("payroll_view.jsp").forward(request, response);
    }
}