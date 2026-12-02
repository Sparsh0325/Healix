package vgt.models;

import com.mongodb.client.MongoCollection;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.regex.Pattern;
import org.bson.Document;
import sparsh.javaee.healix.MongoStore;

import static com.mongodb.client.model.Filters.*;
import static com.mongodb.client.model.Updates.*;

public class DoctorModels {
    private String doctor_id, doctor_name, speciality, qualification, experience, open_timing, close_timing;
    private String email_of_hospital, contact, email, password, conf_password;
    private int monday, tuesday, wednesday, thursday, friday, saturday, sunday;

    public DoctorModels() { }
    public DoctorModels(String doctor_id, String doctor_name, String speciality, String qualification, String experience,
            String open_timing, String close_timing, String email_of_hospital, String contact, String email,
            String password, String conf_password, int monday, int tuesday, int wednesday, int thursday,
            int friday, int saturday, int sunday) {
        this.doctor_id = doctor_id; this.doctor_name = doctor_name; this.speciality = speciality;
        this.qualification = qualification; this.experience = experience; this.open_timing = open_timing;
        this.close_timing = close_timing; this.email_of_hospital = email_of_hospital; this.contact = contact;
        this.email = email; this.password = password; this.conf_password = conf_password;
        this.monday = monday; this.tuesday = tuesday; this.wednesday = wednesday; this.thursday = thursday;
        this.friday = friday; this.saturday = saturday; this.sunday = sunday;
    }

    public String getDoctor_id() { return doctor_id; }
    public void setDoctor_id(String v) { doctor_id = v; }
    public String getDoctor_name() { return doctor_name; }
    public void setDoctor_name(String v) { doctor_name = v; }
    public String getSpeciality() { return speciality; }
    public void setSpeciality(String v) { speciality = v; }
    public String getQualification() { return qualification; }
    public void setQualification(String v) { qualification = v; }
    public String getExperience() { return experience; }
    public void setExperience(String v) { experience = v; }
    public String getOpen_timing() { return open_timing; }
    public void setOpen_timing(String v) { open_timing = v; }
    public String getClose_timing() { return close_timing; }
    public void setClose_timing(String v) { close_timing = v; }
    public String getEmail_of_hospital() { return email_of_hospital; }
    public void setEmail_of_hospital(String v) { email_of_hospital = v; }
    public String getContact() { return contact; }
    public void setContact(String v) { contact = v; }
    public String getEmail() { return email; }
    public void setEmail(String v) { email = v; }
    public String getPassword() { return password; }
    public void setPassword(String v) { password = v; }
    public String getConf_password() { return conf_password; }
    public void setConf_password(String v) { conf_password = v; }
    public int getMonday() { return monday; }
    public void setMonday(int v) { monday = v; }
    public int getTuesday() { return tuesday; }
    public void setTuesday(int v) { tuesday = v; }
    public int getWednesday() { return wednesday; }
    public void setWednesday(int v) { wednesday = v; }
    public int getThursday() { return thursday; }
    public void setThursday(int v) { thursday = v; }
    public int getFriday() { return friday; }
    public void setFriday(int v) { friday = v; }
    public int getSaturday() { return saturday; }
    public void setSaturday(int v) { saturday = v; }
    public int getSunday() { return sunday; }
    public void setSunday(int v) { sunday = v; }

    private Document toDocument() {
        return new Document("doctor_id", doctor_id).append("doctor_name", doctor_name).append("speciality", speciality)
                .append("qualification", qualification).append("experience", experience).append("open_timing", open_timing)
                .append("close_timing", close_timing).append("email_of_hospital", email_of_hospital).append("contact", contact)
                .append("email", email).append("monday", monday).append("tuesday", tuesday).append("wednesday", wednesday)
                .append("thursday", thursday).append("friday", friday).append("saturday", saturday).append("sunday", sunday);
    }

    private static DoctorModels fromDocument(Document d) {
        if (d == null) return null;
        DoctorModels x = new DoctorModels();
        x.setDoctor_id(MongoStore.text(d, "doctor_id")); x.setDoctor_name(MongoStore.text(d, "doctor_name"));
        x.setSpeciality(MongoStore.text(d, "speciality")); x.setQualification(MongoStore.text(d, "qualification"));
        x.setExperience(MongoStore.text(d, "experience")); x.setOpen_timing(MongoStore.text(d, "open_timing"));
        x.setClose_timing(MongoStore.text(d, "close_timing")); x.setEmail_of_hospital(MongoStore.text(d, "email_of_hospital"));
        x.setContact(MongoStore.text(d, "contact")); x.setEmail(MongoStore.text(d, "email"));
        x.setMonday(MongoStore.integer(d, "monday")); x.setTuesday(MongoStore.integer(d, "tuesday"));
        x.setWednesday(MongoStore.integer(d, "wednesday")); x.setThursday(MongoStore.integer(d, "thursday"));
        x.setFriday(MongoStore.integer(d, "friday")); x.setSaturday(MongoStore.integer(d, "saturday"));
        x.setSunday(MongoStore.integer(d, "sunday"));
        return x;
    }

    public int SaveDoctor() {
        if (!Objects.equals(password, conf_password) || email == null) return 0;
        MongoCollection<Document> doctors = MongoStore.collection("doctors");
        MongoCollection<Document> users = MongoStore.collection("users");
        if (users.find(eq("email", email)).first() != null) return 0;
        doctor_id = Long.toString(MongoStore.nextId("doctors", "doctor_id"));
        doctors.insertOne(toDocument());
        try {
            users.insertOne(new Document("email", email).append("password", password).append("usertype", "doctor"));
            return 1;
        } catch (RuntimeException ex) {
            doctors.deleteOne(eq("email", email));
            return 0;
        }
    }

    public int UpdateDoctor() {
        MongoCollection<Document> doctors = MongoStore.collection("doctors");
        Document changes = new Document("doctor_name", doctor_name).append("speciality", speciality)
                .append("qualification", qualification).append("experience", experience).append("open_timing", open_timing)
                .append("close_timing", close_timing).append("contact", contact).append("monday", monday)
                .append("tuesday", tuesday).append("wednesday", wednesday).append("thursday", thursday)
                .append("friday", friday).append("saturday", saturday).append("sunday", sunday);
        boolean doctorUpdated = doctors.updateOne(MongoStore.idFilter("doctor_id", doctor_id), new Document("$set", changes)).getMatchedCount() > 0;
        boolean userUpdated = MongoStore.collection("users").updateOne(eq("email", email), set("password", password)).getMatchedCount() > 0;
        return doctorUpdated && userUpdated ? 1 : 0;
    }

    public int DeleteDoctor() {
        long deleted = MongoStore.collection("doctors").deleteOne(MongoStore.idFilter("doctor_id", doctor_id)).getDeletedCount();
        MongoStore.collection("users").deleteOne(eq("email", email));
        return deleted > 0 ? 1 : 0;
    }

    public static ArrayList<DoctorModels> getDoctors() {
        ArrayList<DoctorModels> list = new ArrayList<>();
        MongoStore.collection("doctors").find().sort(new Document("doctor_name", 1)).forEach(d -> list.add(fromDocument(d)));
        return list;
    }

    public static DoctorModels getDoctorById(String id) {
        return fromDocument(MongoStore.collection("doctors").find(MongoStore.idFilter("doctor_id", id)).first());
    }

    public static ArrayList<DoctorModels> getDoctorsByHospital(String hospitalEmail) {
        ArrayList<DoctorModels> list = new ArrayList<>();
        MongoStore.collection("doctors").find(eq("email_of_hospital", hospitalEmail))
                .sort(new Document("doctor_name", 1)).forEach(d -> list.add(fromDocument(d)));
        return list;
    }

    public static DoctorModels getDoctorByEmail(String email) {
        return fromDocument(MongoStore.collection("doctors").find(eq("email", email)).first());
    }

    public static ArrayList<DoctorModels> searchDoctors(String hospitalEmail, String search) {
        ArrayList<DoctorModels> list = new ArrayList<>();
        Pattern match = Pattern.compile(Pattern.quote(search == null ? "" : search), Pattern.CASE_INSENSITIVE);
        MongoStore.collection("doctors").find(and(eq("email_of_hospital", hospitalEmail),
                or(regex("doctor_name", match), regex("speciality", match))))
                .sort(new Document("doctor_name", 1)).forEach(d -> list.add(fromDocument(d)));
        return list;
    }
}
