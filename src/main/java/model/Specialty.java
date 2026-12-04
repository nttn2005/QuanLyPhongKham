package model;

/**
 * Represents a medical specialty offered by the clinic.
 */
public class Specialty {
    private int id;
    private String name;
    private double fee;
    private String roomNumber;
    private String description;

    public Specialty() {
    }

    public Specialty(int id, String name, double fee, String roomNumber, String description) {
        this.id = id;
        this.name = name;
        this.fee = fee;
        this.roomNumber = roomNumber;
        this.description = description;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getFee() {
        return fee;
    }

    public void setFee(double fee) {
        this.fee = fee;
    }

    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
