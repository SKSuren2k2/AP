package com.suren.facade;

import com.suren.dao.UserDAO;
import com.suren.model.User;

public class Userfacade {
    private final UserDAO userDAO;

    public Userfacade() {
        this.userDAO = new UserDAO();
    }

    // Register user
    public boolean registerUser(User user) {
        return userDAO.saveUser(user);
    }

    // Login user
    public User loginUser(String username, String password) {
        return userDAO.login(username, password);
    }
}
