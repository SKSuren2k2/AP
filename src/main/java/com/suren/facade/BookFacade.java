package com.suren.facade;

import com.suren.dao.BookDAO;
import com.suren.model.Book;
import java.util.List;

public class BookFacade {
    private BookDAO bookDAO;

    // Constructor
    public BookFacade() {
        this.bookDAO = new BookDAO();
    }

    // Get all books
    public List<Book> getAllBooks() {
        return bookDAO.getAllBooks();
    }

    // Get book by ID
    public Book getBookById(int id) {
        return bookDAO.getBookById(id);
    }

    // Add new book
    public boolean addBook(Book book) {
        return bookDAO.addBook(book);
    }

    // Update existing book
    public boolean updateBook(Book book) {
        return bookDAO.updateBook(book);
    }

    // Delete book
    public boolean deleteBook(int bookId) {
        return bookDAO.deleteBook(bookId);
    }

    // Update stock
    public boolean updateStock(int bookId, int newStock) {
        return bookDAO.updateStock(bookId, newStock);
    }

    // Search books
    public List<Book> searchBooks(String searchTerm) {
        return bookDAO.searchBooks(searchTerm);
    }

    // Get books by category
    public List<Book> getBooksByCategory(String category) {
        return bookDAO.getBooksByCategory(category);
    }
}