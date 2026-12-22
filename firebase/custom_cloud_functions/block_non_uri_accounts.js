// US 17: only @uri.edu accounts can be created (Google SSO and email sign-up).
// Existing accounts are not affected: this runs only when a new account is made.
const {
  beforeUserCreated,
  HttpsError,
} = require("firebase-functions/v2/identity");

exports.blockNonUriAccounts = beforeUserCreated((event) => {
  const email = ((event.data && event.data.email) || "").toLowerCase();
  if (!email.endsWith("@uri.edu")) {
    throw new HttpsError(
      "invalid-argument",
      "Please use your @uri.edu account",
    );
  }
});
