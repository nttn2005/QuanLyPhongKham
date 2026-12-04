package model;

/**
 * Represents a doctor assigned to a medical specialty.
 */
public class Doctor {
    private int id;
    private String fullName;
    private String degree;
    private int specialtyId;
    private String specialtyName;
    private String phone;

    public Doctor() {
    }

    public Doctor(int id, String fullName, String degree, int specialtyId, String specialtyName, String phone) {
        this.id = id;
        this.fullName = fullName;
        this.degree = degree;
        this.specialtyId = specialtyId;
        this.specialtyName = specialtyName;
        this.phone = phone;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getDegree() {
        return degree;
    }

    public void setDegree(String degree) {
        this.degree = degree;
    }

    public int getSpecialtyId() {
        return specialtyId;
    }

    public void setSpecialtyId(int specialtyId) {
        this.specialtyId = specialtyId;
    }

    public String getSpecialtyName() {
        return specialtyName;
    }

    public void setSpecialtyName(String specialtyName) {
        this.specialtyName = specialtyName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }
}
