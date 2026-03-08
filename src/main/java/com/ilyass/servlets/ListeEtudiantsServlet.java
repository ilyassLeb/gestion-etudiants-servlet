package com.ilyass.servlets;

import com.ilyass.dao.EtudiantDAO;
import com.ilyass.model.Etudiant;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ListeEtudiantsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        EtudiantDAO dao = new EtudiantDAO();
        List<Etudiant> etudiants = dao.getAll();

        req.setAttribute("etudiants", etudiants);

        RequestDispatcher rd = req.getRequestDispatcher("/jsp/listeEtudiants.jsp");
        rd.forward(req, resp);
    }
}
