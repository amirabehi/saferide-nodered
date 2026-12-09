module.exports = {
    uiHost: "0.0.0.0",
    uiPort: process.env.PORT || 1880,

    adminAuth: {
        type: "credentials",
        users: [{
            username: process.env.NODE_RED_USERNAME || "admin",
            password: process.env.NODE_RED_PASSWORD_HASH,
            permissions: "*"
        }]
    },

    credentialSecret: process.env.NODE_RED_CREDENTIAL_SECRET
};
