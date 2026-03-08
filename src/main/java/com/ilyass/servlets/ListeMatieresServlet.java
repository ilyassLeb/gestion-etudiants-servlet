package com.ilyass.servlets;

import com.ilyass.dao.NoteDAO;
import com.ilyass.model.Note;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ListeMatieresServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        int etudiantId = Integer.parseInt(req.getParameter("etudiantId"));
        NoteDAO noteDAO = new NoteDAO();
        List<Note> notes = noteDAO.getNotesByEtudiantId(etudiantId);

        double somme = 0;
        for (Note n : notes) {
            somme += n.getNote();
        }
        double moyenne = notes.isEmpty() ? 0 : somme / notes.size();

        req.setAttribute("notes", notes);
        req.setAttribute("etudiantId", etudiantId);
        req.setAttribute("moyenne", moyenne);

        RequestDispatcher rd = req.getRequestDispatcher("/jsp/listeMatieres.jsp");
        rd.forward(req, resp);
    }
}
