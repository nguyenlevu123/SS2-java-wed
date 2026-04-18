package com.demo.model;

public class Student {

    private String fullName;
    private int score;

    // Constructor rỗng (bắt buộc cho Spring / Jackson / JSP)
    public Student() {
    }

    // Constructor có tham số
    public Student(String fullName, int score) {
        this.fullName = fullName;
        this.score = score;
    }

    // Getter & Setter
    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }

    // (Bonus) Tính xếp loại — nên đặt ở Model thay vì JSP
    public String getRank() {
        if (score >= 90) return "Xuất sắc";
        else if (score >= 80) return "Giỏi";
        else if (score >= 70) return "Khá";
        else if (score >= 60) return "Trung bình khá";
        else if (score >= 50) return "Trung bình";
        else return "Yếu";
    }
}