package com.handwritten.util;

import java.io.File;

import net.sourceforge.tess4j.ITesseract;
import net.sourceforge.tess4j.Tesseract;

public class OCRUtil {

    public static String extractText(String imagePath) {

        String text = "";

        try {

            ITesseract tesseract = new Tesseract();

            tesseract.setDatapath("C:\\Program Files\\Tesseract-OCR\\tessdata");

            tesseract.setLanguage("eng");

            text = tesseract.doOCR(new File(imagePath));

        } catch (Exception e) {

            e.printStackTrace();

        }

        return text;
    }
}