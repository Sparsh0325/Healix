package sparsh.javaee.healix;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.FindIterable;
import com.mongodb.client.model.FindOneAndUpdateOptions;
import com.mongodb.client.model.ReturnDocument;
import com.mongodb.client.model.Updates;
import com.mongodb.client.model.Filters;
import org.bson.Document;

/** Shared MongoDB Atlas connection and small collection helpers. */
public final class MongoStore {
    private static final MongoClient CLIENT = createClient();
    private static final MongoDatabase DATABASE = CLIENT.getDatabase(
            valueOrDefault(System.getenv("HEALIX_MONGODB_DATABASE"), "healix")
    );

    private MongoStore() { }

    private static MongoClient createClient() {
        String uri = System.getenv("HEALIX_MONGODB_URI");
        if (uri == null || uri.isBlank()) {
            throw new IllegalStateException("Set the HEALIX_MONGODB_URI environment variable.");
        }
        return MongoClients.create(uri);
    }

    private static String valueOrDefault(String value, String defaultValue) {
        return value == null || value.isBlank() ? defaultValue : value;
    }

    public static MongoCollection<Document> collection(String name) {
        return DATABASE.getCollection(name);
    }

    public static String text(Document document, String field) {
        Object value = document.get(field);
        return value == null ? null : value.toString();
    }

    public static int integer(Document document, String field) {
        Object value = document.get(field);
        if (value instanceof Number number) return number.intValue();
        if (value == null || value.toString().isBlank()) return 0;
        return Integer.parseInt(value.toString());
    }

    public static org.bson.conversions.Bson idFilter(String field, String value) {
        try {
            return Filters.or(Filters.eq(field, value), Filters.eq(field, Long.parseLong(value)));
        } catch (RuntimeException ignored) {
            return Filters.eq(field, value);
        }
    }

    /** Creates monotonically increasing IDs while preserving IDs already imported from SQL. */
    public static long nextId(String collectionName, String idField) {
        long maximum = 0;
        FindIterable<Document> documents = collection(collectionName).find();
        for (Document document : documents) {
            try {
                maximum = Math.max(maximum, Long.parseLong(text(document, idField)));
            } catch (RuntimeException ignored) { }
        }

        Document counter = collection("counters").findOneAndUpdate(
                new Document("_id", collectionName + "." + idField),
                Updates.combine(Updates.setOnInsert("value", maximum), Updates.inc("value", 1)),
                new FindOneAndUpdateOptions().upsert(true).returnDocument(ReturnDocument.AFTER)
        );
        return ((Number) counter.get("value")).longValue();
    }
}
