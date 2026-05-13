package br.com.web;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import br.com.model.Item;
import br.com.dao.ItemDAO;

@WebServlet("/AchadosPerdidosServlet")
public class AchadosPerdidosServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private ItemDAO dao = new ItemDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        try {
            if (action == null || action.equals("listar")) {
                listar(request, response);
            } else if (action.equals("excluir")) {
                excluir(request, response);
            } else if (action.equals("devolver")) {
                marcarComoDevolvido(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("cadastrar".equals(action)) {
            cadastrar(request, response);
        }
    }

    // F02: Listar itens (Adaptado para o método listar() sem parâmetros do seu DAO)
    private void listar(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Item> lista = dao.listar(); 
        request.setAttribute("itens", lista);
        request.getRequestDispatcher("itens.jsp").forward(request, response);
    }

    // F01: Cadastrar item
    private void cadastrar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Item item = new Item();
        // preenchendo de acordo com os atributos do seu colega
        item.setNome_item(request.getParameter("nome_item"));
        item.setDescricao(request.getParameter("descricao"));
        
        String dataStr = request.getParameter("data_achado");
        if (dataStr != null && !dataStr.isEmpty()) {
            item.setData_achado(LocalDate.parse(dataStr));
        }
        
        item.setLocal_achado(request.getParameter("local_achado"));
        item.setStatus_item(true); // true = ACHADO (Boolean no banco)

        dao.inserir(item); // Nome correto do método dele
        response.sendRedirect("AchadosPerdidosServlet?action=listar");
    }

    // F04: Marcar como devolvido
    private void marcarComoDevolvido(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        
        // Busca o item, altera o status para false (Devolvido) e atualiza
        Item item = dao.buscarPorId(id);
        if (item != null) {
            item.setStatus_item(false); // false = DEVOLVIDO
            dao.atualizar(item);
        }
        
        response.sendRedirect("AchadosPerdidosServlet?action=listar");
    }

    // F05: Excluir item
    private void excluir(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.excluir(id); // Nome correto do método dele
        response.sendRedirect("AchadosPerdidosServlet?action=listar");
    }
}