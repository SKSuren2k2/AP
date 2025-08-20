package com.suren.model;

public class User {
    private int userId;
    private String username;
    private String password;
    private String name;
    private String email;
    private String contactNo;
    private String address;
    private String role;

    // ✅ No-argument constructor
    public User() {
    }

    // Existing full-argument constructor
    public User(int userId, String username, String password, String name,
                String email, String contactNo, String address, String role) {
        this.userId = userId;
        this.username = username;
        this.password = password;
        this.name = name;
        this.email = email;
        this.contactNo = contactNo;
        this.address = address;
        this.role = role;
    }

    // ✅ Add setters
    public void setUserId(int userId) { this.userId = userId; }
    public void setUsername(String username) { this.username = username; }
    public void setPassword(String password) { this.password = password; }
    public void setName(String name) { this.name = name; }
    public void setEmail(String email) { this.email = email; }
    public void setContactNo(String contactNo) { this.contactNo = contactNo; }
    public void setAddress(String address) { this.address = address; }
    public void setRole(String role) { this.role = role; }

    // Getters (keep existing)
    public int getUserId() { return userId; }
    public String getUsername() { return username; }
    public String getPassword() { return password; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getContactNo() { return contactNo; }
    public String getAddress() { return address; }
    public String getRole() { return role; }

    // Builder class (optional, keep existing)
    public static class UserBuilder {
        private int userId;
        private String username;
        private String password;
        private String name;
        private String email;
        private String contactNo;
        private String address;
        private String role;

        public UserBuilder userId(int userId) { this.userId = userId; return this; }
        public UserBuilder username(String username) { this.username = username; return this; }
        public UserBuilder password(String password) { this.password = password; return this; }
        public UserBuilder name(String name) { this.name = name; return this; }
        public UserBuilder email(String email) { this.email = email; return this; }
        public UserBuilder contactNo(String contactNo) { this.contactNo = contactNo; return this; }
        public UserBuilder address(String address) { this.address = address; return this; }
        public UserBuilder role(String role) { this.role = role; return this; }

        public User build() {
            return new User(userId, username, password, name, email, contactNo, address, role);
        }
    }
}
