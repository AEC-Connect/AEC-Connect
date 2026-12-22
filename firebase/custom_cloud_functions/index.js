const admin = require("firebase-admin/app");
admin.initializeApp();

const updateCourseAvailability = require("./update_course_availability.js");
exports.updateCourseAvailability =
  updateCourseAvailability.updateCourseAvailability;
const sendScheduledUserAlerts = require("./send_scheduled_user_alerts.js");
exports.sendScheduledUserAlerts =
  sendScheduledUserAlerts.sendScheduledUserAlerts;
const blockNonUriAccounts = require("./block_non_uri_accounts.js");
exports.blockNonUriAccounts = blockNonUriAccounts.blockNonUriAccounts;
