package com.suren.facade;

import com.suren.dao.ContactMessageDAO;
import com.suren.model.ContactMessage;

public class ContactMessageFacade {
    private ContactMessageDAO dao;

    public ContactMessageFacade() {
        dao = new ContactMessageDAO();
    }

    public boolean sendMessage(ContactMessage msg) {
        return dao.save(msg);
    }
}
