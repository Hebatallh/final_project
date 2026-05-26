const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();
const db = admin.firestore();

/**
 * جعل أول مستخدم فقط admin والباقي user
 * آمن ضد race conditions باستخدام transaction
 */
exports.setFirstUserAsAdmin = functions.firestore
  .document("users/{userId}")
  .onCreate(async (snap, context) => {
    const userId = context.params.userId;
    const userRef = snap.ref;

    try {
      await db.runTransaction(async (transaction) => {
        const usersCollection = db.collection("users");

        // نأخذ أي مستخدم موجود (غير هذا الجديد)
        const existingUsersSnapshot = await transaction.get(
          usersCollection.limit(1)
        );

        // إذا ما فيه أي مستخدم قبل هذا → هذا أول واحد
        if (existingUsersSnapshot.empty) {
          transaction.set(userRef, {
            role: "admin",
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
          });

          console.log(`👑 First user promoted to admin: ${userId}`);
        } else {
          // أي مستخدم بعده → user
          transaction.set(
            userRef,
            {
              role: "user",
              createdAt: admin.firestore.FieldValue.serverTimestamp(),
            },
            { merge: true }
          );

          console.log(`👤 Normal user created: ${userId}`);
        }
      });

      return null;
    } catch (error) {
      console.error(`🔥 Error processing user ${userId}:`, error);
      return null;
    }
  });