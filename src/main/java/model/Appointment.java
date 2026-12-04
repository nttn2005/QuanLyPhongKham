package model;

import java.sql.Date;
import java.sql.Timestamp;

/**
 * Represents a patient appointment record, enriched with joined specialty and doctor fields.
 */
public class Appointment {
    private int id;
    private String patientName;
    private String phone;
    private String gender;
    private Integer birthYear;
    private int specialtyId;
    private String specialtyName;
    private String roomNumber;
    private double fee;
    private Integer doctorId;
    private String doctorName;
    private String doctorDegree;
    private Date appointmentDate;
    private String appointmentTime;
    private String status;
    private String symptoms;
    private String doctorNotes;
    private Timestamp createdAt;

    public Appointment() {
    }

    public Appointment(int id, String patientName, String phone, String gender, Integer birthYear,
            int specialtyId, String specialtyName, String roomNumber, double fee,
            Integer doctorId, String doctorName, String doctorDegree,
            Date appointmentDate, String appointmentTime, String status,
            String symptoms, String doctorNotes, Timestamp createdAt) {
        this.id = id;
        this.patientName = patientName;
        this.phone = phone;
        this.gender = gender;
        this.birthYear = birthYear;
        this.specialtyId = specialtyId;
        this.specialtyName = specialtyName;
        this.roomNumber = roomNumber;
        this.fee = fee;
        this.doctorId = doctorId;
        this.doctorName = doctorName;
        this.doctorDegree = doctorDegree;
        this.appointmentDate = appointmentDate;
        this.appointmentTime = appointmentTime;
        this.status = status;
        this.symptoms = symptoms;
        this.doctorNotes = doctorNotes;
        this.createdAt = createdAt;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPatientName() {
        return patientName;
    }

    public void setPatientName(String patientName) {
        this.patientName = patientName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public Integer getBirthYear() {
        return birthYear;
    }

    public void setBirthYear(Integer birthYear) {
        this.birthYear = birthYear;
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

    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public double getFee() {
        return fee;
    }

    public void setFee(double fee) {
        this.fee = fee;
    }

    public Integer getDoctorId() {
        return doctorId;
    }

    public void setDoctorId(Integer doctorId) {
        this.doctorId = doctorId;
    }

    public String getDoctorName() {
        return doctorName;
    }

    public void setDoctorName(String doctorName) {
        this.doctorName = doctorName;
    }

    public String getDoctorDegree() {
        return doctorDegree;
    }

    public void setDoctorDegree(String doctorDegree) {
        this.doctorDegree = doctorDegree;
    }

    public Date getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(Date appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public String getAppointmentTime() {
        return appointmentTime;
    }

    public void setAppointmentTime(String appointmentTime) {
        this.appointmentTime = appointmentTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getSymptoms() {
        return symptoms;
    }

    public void setSymptoms(String symptoms) {
        this.symptoms = symptoms;
    }

    public String getDoctorNotes() {
        return doctorNotes;
    }

    public void setDoctorNotes(String doctorNotes) {
        this.doctorNotes = doctorNotes;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
