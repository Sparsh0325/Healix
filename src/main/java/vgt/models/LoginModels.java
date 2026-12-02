package vgt.models;

import com.mongodb.client.MongoCollection;
import org.bson.Document;
import sparsh.javaee.healix.MongoStore;

import static com.mongodb.client.model.Filters.and;
import static com.mongodb.client.model.Filters.eq;
import static com.mongodb.client.model.Updates.set;

public class LoginModels {
    private String email;
    private String password;
    private String usertype;

    public LoginModels() { }
    public LoginModels(String email, String password) { this.email = email; this.password = password; }
    public void setEmail(String email) { this.email = email; }
    public String getEmail() { return email; }
    public void setPassword(String password) { this.password = password; }
    public String getPassword() { return password; }
    public void setUsertype(String usertype) { this.usertype = usertype; }
    public String getUsertype() { return usertype; }

    public boolean checkLogin() {
        Document user = MongoStore.collection("users").find(and(eq("email", email), eq("password", password))).first();
        if (user == null) return false;
        usertype = MongoStore.text(user, "usertype");
        return usertype != null;
    }

    public static Document getUserByEmail(String email) {
        return MongoStore.collection("users").find(eq("email", email)).first();
    }

    public static String getPasswordByEmail(String email) {
        Document user = getUserByEmail(email);
        return user == null ? "" : MongoStore.text(user, "password");
    }

    public boolean changePassword(String oldPassword, String newPassword) {
        MongoCollection<Document> users = MongoStore.collection("users");
        return users.updateOne(and(eq("email", email), eq("password", oldPassword)), set("password", newPassword)).getModifiedCount() == 1;
    }
}
