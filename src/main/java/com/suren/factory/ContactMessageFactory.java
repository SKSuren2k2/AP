package com.suren.factory;

import com.suren.model.ContactMessage;

public class ContactMessageFactory {

    // Create message for logged-in user
    public static ContactMessage create(Integer userId, String senderName, String senderEmail,
                                        String subject, String message) {
        return new ContactMessage(userId, senderName, senderEmail, subject, message);
    }

    // Create message for guest user (userId will be null)
    public static ContactMessage create(String senderName, String senderEmail,
                                        String subject, String message) {
        return new ContactMessage(senderName, senderEmail, subject, message);
    }

    // Create with all parameters
    public static ContactMessage create(int messageId, Integer userId, String senderName,
                                        String senderEmail, String subject, String message) {
        ContactMessage msg = new ContactMessage(userId, senderName, senderEmail, subject, message);
        msg.setMessageId(messageId);
        return msg;
    }
}