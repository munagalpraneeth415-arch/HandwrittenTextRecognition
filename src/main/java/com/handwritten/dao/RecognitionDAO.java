package com.handwritten.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.handwritten.model.Recognition;
import com.handwritten.util.DBConnection;

public class RecognitionDAO {

    // Save uploaded image
    public boolean saveRecognition(Recognition recognition) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO recognition_history(user_email,image_name,extracted_text) VALUES(?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, recognition.getUserEmail());
            ps.setString(2, recognition.getImageName());
            ps.setString(3, recognition.getExtractedText());

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Update OCR text
    public boolean updateExtractedText(String imageName, String extractedText) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE recognition_history SET extracted_text=? WHERE image_name=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, extractedText);
            ps.setString(2, imageName);

            status = ps.executeUpdate() > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Get all uploads of a user
    public List<Recognition> getHistory(String email) {

        List<Recognition> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM recognition_history WHERE user_email=? ORDER BY upload_date DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Recognition recognition = new Recognition();

                recognition.setId(rs.getInt("id"));
                recognition.setUserEmail(rs.getString("user_email"));
                recognition.setImageName(rs.getString("image_name"));
                recognition.setExtractedText(rs.getString("extracted_text"));
                recognition.setUploadDate(rs.getString("upload_date")); // <-- Add this line

                list.add(recognition);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public boolean deleteHistory(int id) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM recognition_history WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

}