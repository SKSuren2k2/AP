package com.suren.factory;

import com.suren.model.Book;

public class BookFactory {
    public static Book createBook(int id, String title, String author, String category, double price, int stock, String imageName) {
        return new Book(id, title, author, category, price, stock, imageName);
    }
}
