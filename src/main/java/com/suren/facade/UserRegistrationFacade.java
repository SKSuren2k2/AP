package com.suren.facade;

import com.suren.dao.UserDAO;
import com.suren.model.User;

public class UserRegistrationFacade {
    private final UserDAO userDAO;

    public UserRegistrationFacade() {
        this.userDAO = new UserDAO();
    }

    public boolean register(User user) {
        return userDAO.saveUser(user);
    }
}
