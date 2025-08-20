package com.suren.model;

import java.sql.Timestamp;

public class ContactMessage {
    private int messageId;
    private Integer userId; // Changed to Integer to allow null values
    private String senderName;
    private String senderEmail;
    private String subject;
    private String message;
    private Timestamp createdAt;

    // Default constructor
    public ContactMessage() {
    }

    // Constructor for guest users (no userId)
    public ContactMessage(String senderName, String senderEmail, String subject, String message) {
        this.senderName = senderName;
        this.senderEmail = senderEmail;
        this.subject = subject;
        this.message = message;
    }

    // Constructor for logged-in users
    public ContactMessage(Integer userId, String senderName, String senderEmail, String subject, String message) {
        this.userId = userId;
        this.senderName = senderName;
        this.senderEmail = senderEmail;
        this.subject = subject;
        this.message = message;
    }

    // Full constructor
    public ContactMessage(int messageId, Integer userId, String senderName, String senderEmail,
                          String subject, String message, Timestamp createdAt) {
        this.messageId = messageId;
        this.userId = userId;
        this.senderName = senderName;
        this.senderEmail = senderEmail;
        this.subject = subject;
        this.message = message;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public int getMessageId() {
        return messageId;
    }

    public void setMessageId(int messageId) {
        this.messageId = messageId;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getSenderName() {
        return senderName;
    }

    public void setSenderName(String senderName) {
        this.senderName = senderName;
    }

    public String getSenderEmail() {
        return senderEmail;
    }

    public void setSenderEmail(String senderEmail) {
        this.senderEmail = senderEmail;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    @Override
    public String toString() {
        return "ContactMessage{" +
                "messageId=" + messageId +
                ", userId=" + userId +
                ", senderName='" + senderName + '\'' +
                ", senderEmail='" + senderEmail + '\'' +
                ", subject='" + subject + '\'' +
                ", message='" + message + '\'' +
                ", createdAt=" + createdAt +
                '}';
    }
}