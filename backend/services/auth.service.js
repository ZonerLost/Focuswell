const httpStatus = require('http-status');
const tokenService = require('./token.service');
const userService = require('./user.service');
const Token = require('../models/token.model');
const ApiError = require('../utils/ApiError');
const { tokenTypes } = require('../config/tokens');
const User = require('../models/user.model');

/**
 * Login with username and password
 * @param {string} email
 * @param {string} password
 * @returns {Promise<User>}
 */
const loginUserWithEmailAndPassword = async (email, password) => {
  const user = await userService.getUserByEmail(email);
  if (!user || !(await user.isPasswordMatch(password))) {
    throw new ApiError(httpStatus.UNAUTHORIZED, 'Incorrect email or password');
  }
  return user;
};

/**
 * Logout
 * @param {string} refreshToken
 * @returns {Promise}
 */
const logout = async (refreshToken) => {
  const refreshTokenDoc = await Token.findOne({ token: refreshToken, type: tokenTypes.REFRESH, blacklisted: false });
  if (!refreshTokenDoc) {
    throw new ApiError(httpStatus.NOT_FOUND, 'Not found');
  }
  await refreshTokenDoc.remove();
};

/**
 * Refresh auth tokens
 * @param {string} refreshToken
 * @returns {Promise<Object>}
 */
const refreshAuth = async (refreshToken) => {
  try {
    const refreshTokenDoc = await tokenService.verifyToken(refreshToken, tokenTypes.REFRESH);
    const user = await userService.getUserById(refreshTokenDoc.user);
    if (!user) {
      throw new Error();
    }
    await refreshTokenDoc.remove();
    return tokenService.generateAuthTokens(user);
  } catch (error) {
    throw new ApiError(httpStatus.UNAUTHORIZED, 'Please authenticate');
  }
};

/**
 * Reset password
 * @param {string} resetPasswordToken
 * @param {string} newPassword
 * @returns {Promise}
 */
const resetPassword = async (resetPasswordToken, newPassword) => {
  try {
    const resetPasswordTokenDoc = await tokenService.verifyToken(resetPasswordToken, tokenTypes.RESET_PASSWORD);
    const user = await userService.getUserById(resetPasswordTokenDoc.user);
    if (!user) {
      throw new Error();
    }
    await userService.updateUserById(user.id, { password: newPassword });
    await Token.deleteMany({ user: user.id, type: tokenTypes.RESET_PASSWORD });
  } catch (error) {
    throw new ApiError(httpStatus.UNAUTHORIZED, 'Password reset failed');
  }
};

/**
 * Verify email
 * @param {string} verifyEmailToken
 * @returns {Promise}
 */
const verifyEmail = async (verifyEmailToken) => {
  try {
    const verifyEmailTokenDoc = await tokenService.verifyToken(verifyEmailToken, tokenTypes.VERIFY_EMAIL);
    const user = await userService.getUserById(verifyEmailTokenDoc.user);
    if (!user) {
      throw new Error();
    }
    await Token.deleteMany({ user: user.id, type: tokenTypes.VERIFY_EMAIL });
    await userService.updateUserById(user.id, { isEmailVerified: true });
  } catch (error) {
    throw new ApiError(httpStatus.UNAUTHORIZED, 'Email verification failed');
  }
};
const savePasswordResetOtpByEmail = async (email, passwordResetOtp) => {
  const passwordResetOtpExpires = new Date(Date.now() + 10 * 60 * 1000); // 10 minutes
  const user = await User.findOneAndUpdate({ email: email }, { passwordResetOtp, passwordResetOtpExpires }, { new: true });
  if (!user) {
    throw new Error('User not found');
  }
  return user;
};
const CreateNewPassword = async (userId, newPassword, confirmPassword) => {
  if (newPassword !== confirmPassword) {
    throw new ApiError(400, 'Passwords do not match');
  }

  const user = await userService.getUserById(userId);
  if (!user) {
    throw new ApiError(404, 'User not found');
  }

  user.password = newPassword;
  await user.save();

  return { message: 'Password updated successfully' };
};
const googleauth = async (code) => {
  try {
    // Get Google tokens
    const googleauthres = await oauth2client.getToken(code);
    oauth2client.setCredentials(googleauthres.tokens);

    // Get user info from Google (using v2 endpoint, v1 is deprecated)
    const userRes = await axios.get(
      `https://www.googleapis.com/oauth2/v2/userinfo?access_token=${googleauthres.tokens.access_token}`
    );
    const { email, given_name, family_name } = userRes.data;

  // Find or create user in your DB
  let user = await userService.getUserByEmail(email);
  if (!user) {
    // Generate a random password for Google users (must contain letter + number per validation)
    const randomPassword = crypto.randomBytes(8).toString('hex') + 'Aa1';
    user = await userService.createUser({
      user_email: email,
      user_first_name: given_name,
      user_last_name: family_name,
      user_password: randomPassword,
      user_verified: true,
      googleAccessToken: googleauthres.tokens.access_token,
      googleRefreshToken: googleauthres.tokens.refresh_token,
      googleTokenExpiry: googleauthres.tokens.expiry_date,
      // add other fields as needed
    });
  } else {
    // Update tokens if user already exists
    user.googleAccessToken = googleauthres.tokens.access_token;
    if (googleauthres.tokens.refresh_token) {
      user.googleRefreshToken = googleauthres.tokens.refresh_token;
    }
    user.googleTokenExpiry = googleauthres.tokens.expiry_date;
    await user.save();
  }

  // Generate JWT token for the user
  const tokens = await tokenService.generateAuthTokens(user);

  return {
    user,
    tokens,
    message: 'google authentication successful',
  };
  } catch (error) {
    throw new ApiError(httpStatus.UNAUTHORIZED, 'Google authentication failed: ' + error.message);
  }
};

const saveOtpByEmail = async (email, emailVerificationOtp) => {
  const emailVerificationOtpExpires = new Date(Date.now() + 10 * 60 * 1000); // 10 minutes
  const user = await User.findOneAndUpdate({ email: email }, { emailVerificationOtp, emailVerificationOtpExpires }, { new: true });
  if (!user) {
    throw new Error('User not found');
  }
  return user;
};

module.exports = {
  loginUserWithEmailAndPassword,
  logout,
  refreshAuth,
  resetPassword,
  verifyEmail,
  savePasswordResetOtpByEmail,
  CreateNewPassword,
  googleauth,
  savePasswordResetOtpByEmail,
  saveOtpByEmail,
};
