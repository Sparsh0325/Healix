package vgt.models;

import com.mongodb.client.MongoCollection;
import java.util.ArrayList;
import java.util.Objects;
import java.util.regex.Pattern;
import org.bson.Document;
import sparsh.javaee.healix.MongoStore;

import static com.mongodb.client.model.Filters.*;
import static com.mongodb.client.model.Updates.*;

public class HospitalModels {
    private String hospital_id, hosp_name, address, contact, email, type, open_timing, close_timing;
    private String year_of_trust, password, conf_password;

    public HospitalModels() { }
    public HospitalModels(String hospital_id, String hosp_name, String address, String contact, String email,
            String type, String open_timing, String close_timing, String year_of_trust, String password, String conf_password) {
        this.hospital_id=hospital_id; this.hosp_name=hosp_name; this.address=address; this.contact=contact;
        this.email=email; this.type=type; this.open_timing=open_timing; this.close_timing=close_timing;
        this.year_of_trust=year_of_trust; this.password=password; this.conf_password=conf_password;
    }
    public String getHospital_id() { return hospital_id; }
    public void setHospital_id(String v) { hospital_id=v; }
    public String getHosp_name() { return hosp_name; }
    public void setHosp_name(String v) { hosp_name=v; }
    public String getAddress() { return address; }
    public void setAddress(String v) { address=v; }
    public String getContact() { return contact; }
    public void setContact(String v) { contact=v; }
    public String getEmail() { return email; }
    public void setEmail(String v) { email=v; }
    public String getType() { return type; }
    public void setType(String v) { type=v; }
    public String getOpen_timing() { return open_timing; }
    public void setOpen_timing(String v) { open_timing=v; }
    public String getClose_timing() { return close_timing; }
    public void setClose_timing(String v) { close_timing=v; }
    public String getYear_of_trust() { return year_of_trust; }
    public void setYear_of_trust(String v) { year_of_trust=v; }
    public String getPassword() { return password; }
    public void setPassword(String v) { password=v; }
    public String getConf_password() { return conf_password; }
    public void setConf_password(String v) { conf_password=v; }

    private Document toDocument() {
        return new Document("hospital_id", hospital_id).append("hosp_name", hosp_name).append("address", address)
                .append("contact", contact).append("email", email).append("type", type).append("open_timing", open_timing)
                .append("close_timing", close_timing).append("year_of_trust", year_of_trust);
    }
    private static HospitalModels fromDocument(Document d) {
        if (d == null) return null;
        HospitalModels x = new HospitalModels();
        x.setHospital_id(MongoStore.text(d,"hospital_id")); x.setHosp_name(MongoStore.text(d,"hosp_name"));
        x.setAddress(MongoStore.text(d,"address")); x.setContact(MongoStore.text(d,"contact"));
        x.setEmail(MongoStore.text(d,"email")); x.setType(MongoStore.text(d,"type"));
        x.setOpen_timing(MongoStore.text(d,"open_timing")); x.setClose_timing(MongoStore.text(d,"close_timing"));
        x.setYear_of_trust(MongoStore.text(d,"year_of_trust"));
        return x;
    }

    public int SaveHospital() {
        if (!Objects.equals(password, conf_password) || email == null) return 0;
        MongoCollection<Document> hospitals = MongoStore.collection("hospitals");
        MongoCollection<Document> users = MongoStore.collection("users");
        if (users.find(eq("email", email)).first() != null) return 0;
        hospital_id = Long.toString(MongoStore.nextId("hospitals", "hospital_id"));
        hospitals.insertOne(toDocument());
        try {
            users.insertOne(new Document("email", email).append("password", password).append("usertype", "hospital"));
            return 1;
        } catch (RuntimeException ex) {
            hospitals.deleteOne(eq("email", email));
            return 0;
        }
    }

    public int UpdateHospital() {
        boolean hospitalUpdated = MongoStore.collection("hospitals").updateOne(MongoStore.idFilter("hospital_id", hospital_id),
                new Document("$set", new Document("hosp_name", hosp_name).append("address", address).append("contact", contact)
                        .append("email", email).append("type", type).append("open_timing", open_timing)
                        .append("close_timing", close_timing).append("year_of_trust", year_of_trust))).getMatchedCount() > 0;
        boolean userUpdated = MongoStore.collection("users").updateOne(eq("email", email), set("password", password)).getMatchedCount() > 0;
        return hospitalUpdated && userUpdated ? 1 : 0;
    }

    public int DeleteHospital() {
        long deleted = MongoStore.collection("hospitals").deleteOne(MongoStore.idFilter("hospital_id", hospital_id)).getDeletedCount();
        MongoStore.collection("users").deleteOne(eq("email", email));
        return deleted > 0 ? 1 : 0;
    }

    public static HospitalModels getHospitalById(String id, String email) {
        return fromDocument(MongoStore.collection("hospitals").find(and(MongoStore.idFilter("hospital_id", id), eq("email", email))).first());
    }
    public static ArrayList<HospitalModels> getHospitals() {
        ArrayList<HospitalModels> list = new ArrayList<>();
        MongoStore.collection("hospitals").find().sort(new Document("hosp_name", 1)).forEach(d -> list.add(fromDocument(d)));
        return list;
    }
    public static HospitalModels getHospitalByEmail(String email) {
        return fromDocument(MongoStore.collection("hospitals").find(eq("email", email)).first());
    }
    public static HospitalModels getHospitalByName(String name) {
        return fromDocument(MongoStore.collection("hospitals").find(eq("hosp_name", name)).first());
    }
    public static ArrayList<HospitalModels> searchHospitals(String search) {
        ArrayList<HospitalModels> list = new ArrayList<>();
        Pattern match = Pattern.compile(Pattern.quote(search == null ? "" : search), Pattern.CASE_INSENSITIVE);
        MongoStore.collection("hospitals").find(or(regex("hosp_name", match), regex("type", match), regex("address", match)))
                .sort(new Document("hosp_name", 1)).forEach(d -> list.add(fromDocument(d)));
        return list;
    }
}
