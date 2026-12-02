package vgt.models;

import com.mongodb.client.MongoCollection;
import java.util.Objects;
import org.bson.Document;
import sparsh.javaee.healix.MongoStore;

import static com.mongodb.client.model.Filters.eq;
import static com.mongodb.client.model.Updates.combine;
import static com.mongodb.client.model.Updates.set;

public class AdminModels {
    private String admname, address, contact, email, password, conf_password;

    public AdminModels() { }
    public AdminModels(String admname, String address, String contact, String email, String password, String conf_password) {
        this.admname = admname; this.address = address; this.contact = contact; this.email = email;
        this.password = password; this.conf_password = conf_password;
    }
    public String getAdmname() { return admname; }
    public void setAdmname(String admname) { this.admname = admname; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getConf_password() { return conf_password; }
    public void setConf_password(String conf_password) { this.conf_password = conf_password; }

    public int SaveAdmin() {
        if (email == null || password == null || !Objects.equals(password, conf_password)) return 0;
        MongoCollection<Document> admins = MongoStore.collection("admins");
        MongoCollection<Document> users = MongoStore.collection("users");
        if (users.find(eq("email", email)).first() != null) return 0;
        admins.insertOne(new Document("admname", admname).append("address", address).append("contact", contact).append("email", email));
        try {
            users.insertOne(new Document("email", email).append("password", password).append("usertype", "admin"));
            return 1;
        } catch (RuntimeException ex) {
            admins.deleteOne(eq("email", email));
            return 0;
        }
    }

    public int updateAdmin() {
        return MongoStore.collection("admins").updateOne(eq("email", email),
                combine(set("admname", admname), set("contact", contact), set("address", address))).getMatchedCount() > 0 ? 1 : 0;
    }

    public static AdminModels getAdminByEmail(String email) {
        Document d = MongoStore.collection("admins").find(eq("email", email)).first();
        if (d == null) return null;
        AdminModels admin = new AdminModels();
        admin.setAdmname(MongoStore.text(d, "admname"));
        admin.setAddress(MongoStore.text(d, "address"));
        admin.setContact(MongoStore.text(d, "contact"));
        admin.setEmail(MongoStore.text(d, "email"));
        return admin;
    }
}
