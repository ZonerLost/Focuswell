/* eslint-disable prettier/prettier */
const {google} = require('googleapis');

const { GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET } = process.env;

const redirectUrl = process.env.GOOGLE_OAUTH_REDIRECT_URI || 'http://localhost:4000/api/v1/auth/google/callback';

exports.oauth2client = new google.auth.OAuth2(
    GOOGLE_CLIENT_ID,
    GOOGLE_CLIENT_SECRET,
    redirectUrl
)
