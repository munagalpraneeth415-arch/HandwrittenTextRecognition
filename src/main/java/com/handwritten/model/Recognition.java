package com.handwritten.model;

public class Recognition {

    private int id;
    private String userEmail;
    private String imageName;
    private String extractedText;
    private String uploadDate;

    public Recognition() {

    }

    public Recognition(String userEmail, String imageName, String extractedText) {
        this.userEmail = userEmail;
        this.imageName = imageName;
        this.extractedText = extractedText;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUserEmail() {
        return userEmail;
    }

    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }

    public String getImageName() {
        return imageName;
    }

    public void setImageName(String imageName) {
        this.imageName = imageName;
    }

    public String getExtractedText() {
        return extractedText;
    }

    public void setExtractedText(String extractedText) {
        this.extractedText = extractedText;
    }

    public String getUploadDate() {
        return uploadDate;
    }

    public void setUploadDate(String uploadDate) {
        this.uploadDate = uploadDate;
    }
}