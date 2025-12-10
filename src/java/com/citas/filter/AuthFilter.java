package com.citas.filter;

import com.citas.model.Usuario;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

@WebFilter("/*")
public class AuthFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);

        String loginURI = request.getContextPath() + "/auth/login.jsp";
        String registroURI = request.getContextPath() + "/auth/registro.jsp";
        String loginServlet = request.getContextPath() + "/LoginServlet";
        String registroServlet = request.getContextPath() + "/RegistroServlet";

        boolean loggedIn = session != null && session.getAttribute("usuario") != null;
        boolean loginRequest = request.getRequestURI().equals(loginURI) || 
                              request.getRequestURI().equals(registroURI) ||
                              request.getRequestURI().equals(loginServlet) ||
                              request.getRequestURI().equals(registroServlet);

        if (loggedIn || loginRequest || request.getRequestURI().endsWith(".css") || request.getRequestURI().endsWith(".js")) {
            chain.doFilter(request, response);
        } else {
            response.sendRedirect("auth/login.jsp");
        }
    }

    public void init(FilterConfig filterConfig) {}
    public void destroy() {}
}