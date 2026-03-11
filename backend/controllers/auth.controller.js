const httpStatus = require('http-status');
const catchAsync = require('../utils/catchAsync');
const { authService, userService, tokenService, emailService } = require('../services');


const generateOtp = () => {
  return Math.floor(10009 + Math.random() * 90000).toString();
};



const register = catchAsync(async (req, res) => {
  const user = await userService.createUser(req.body);
  const emailVerificationOtp = generateOtp();

  await authService.saveOtpByEmail(user.email, emailVerificationOtp);

  await emailService.sendVerificationEmaiotp(user.email, emailVerificationOtp);
  const tokens = await tokenService.generateAuthTokens(user);
  res.status(201).send({ user, tokens });
});

const login = catchAsync(async (req, res) => {
  const { email, password } = req.body;
  const user = await authService.loginUserWithEmailAndPassword(email, password);
  const tokens = await tokenService.generateAuthTokens(user);
  res.send({ user, tokens });
});

const logout = catchAsync(async (req, res) => {
  await authService.logout(req.body.refreshToken);
  res.status(204).send();
});

const refreshTokens = catchAsync(async (req, res) => {
  const tokens = await authService.refreshAuth(req.body.refreshToken);
  res.send({ ...tokens });
});

const forgotPassword = catchAsync(async (req, res) => {
  const resetPasswordToken = await tokenService.generateResetPasswordToken(req.body.email);
  await emailService.sendResetPasswordEmail(req.body.email, resetPasswordToken);
  res.status(204).send();
});

const resetPassword = catchAsync(async (req, res) => {
  await authService.resetPassword(req.query.token, req.body.password);
  res.status(204).send();
});

const sendVerificationEmail = catchAsync(async (req, res) => {
  const verifyEmailToken = await tokenService.generateVerifyEmailToken(req.user);
  await emailService.sendVerificationEmail(req.user.email, verifyEmailToken);
  res.status(204).send();
});

const verifyEmail = catchAsync(async (req, res) => {
  await authService.verifyEmail(req.query.token);
  res.status(204).send();
});

const verifyEmailOtpForgetPassword = catchAsync(async (req, res) => {
  const { email, passwordResetOtp } = req.body;
  const user = await userService.getUserByEmail(email);
  if (!user) {
    return res.status(404).send({ message: 'User not found' });
  }
  if (user.passwordResetOtp === passwordResetOtp && user.passwordResetOtpExpires > Date.now()) {
    user.passwordResetOtp = undefined;
    user.passwordResetOtpExpires = undefined;
    await user.save();
    const tokens = await tokenService.generateAuthTokens(user);
    return res.send({ message: 'Password reset otp verified successfully', user, tokens });
  }
  return res.status(400).send({ message: 'Invalid or expired OTP' });
});

const ForgetPasswordverifyOTP = catchAsync(async (req, res) => {
  const { passwordResetOtp } = req.body;

  if (!passwordResetOtp) {
    return res.status(400).json({ message: 'Password reset OTP is required' });
  }

  // Find user by OTP and check expiry
  const user = await userService.getUserByPasswordResetOtp(passwordResetOtp);

  if (!user) {
    return res.status(404).json({ message: 'Invalid or expired OTP' });
  }

  if (user.passwordResetOtpExpires < Date.now()) {
    return res.status(400).json({ message: 'Password reset OTP has expired' });
  }

  // Clear OTP after successful verification
  user.passwordResetOtp = null;
  user.passwordResetOtpExpires = null;
  await user.save();

  // Generate a token for the user (e.g., a short-lived JWT)
  const token = await tokenService.generateAuthTokens(user);

  return res.status(200).json({
    message: 'OTP verified successfully',
    email: user.email,
    token: token.access.token, // or just `token` if you return a single token
  });
});
const forgotpasswordwithotp = catchAsync(async (req, res) => {
  const { email } = req.body;

  if (!email) {
    return res.status(400).json({ message: 'Email is required' });
  }

  const user = await userService.getUserByEmail(email);

  if (!user) {
    return res.status(404).json({ message: 'User not found' });
  }

  const passwordResetOtp = generateOtp();

  await authService.savePasswordResetOtpByEmail(email, passwordResetOtp);

  await emailService.sendResetPasswordEmail(email, passwordResetOtp);

  res.status(200).json({
    success: true,
    message: 'Password reset OTP sent successfully',
  });
});
const CreateNewPassword = catchAsync(async (req, res) => {
  const userId = req.user.id;
  const { newPassword, confirmPassword } = req.body;

  if (!newPassword || !confirmPassword) {
    return res.status(400).json({ message: 'Both newPassword and confirmPassword are required' });
  }

  await authService.CreateNewPassword(userId, newPassword, confirmPassword);

  res.status(200).json({ message: 'Password updated successfully' });
});

const googlelogin = catchAsync(async (req, res) => {
  // Redirect user to Google OAuth consent screen
  const { oauth2client } = require('../config/googleauth');
  const scopes = [
    'https://www.googleapis.com/auth/userinfo.email',
    'https://www.googleapis.com/auth/userinfo.profile',
  ];
  const authUrl = oauth2client.generateAuthUrl({
    access_type: 'offline',
    scope: scopes,
  });
  res.status(200).json({ authUrl, message: 'Redirect to this URL to authenticate with Google' });
});

const googleCallback = catchAsync(async (req, res) => {
  // Handle the callback from Google OAuth
  const { code } = req.query;
  if (!code) {
    return res.status(400).json({ message: 'Google auth code is required' });
  }
  const result = await authService.googleauth(code);
  res.redirect(`focuswell://callback?token=${result.token}`);
});

const sendVerificationEmailotp = catchAsync(async (req, res) => {
  const user = req.user;

  const emailVerificationOtp = generateOtp();

  await authService.saveOtpByEmail(user.email, emailVerificationOtp);

  await emailService.sendVerificationEmaiotp(user.email, emailVerificationOtp);

  res.status(200).json({
    success: true,
    message: 'Verification OTP sent successfully',
  });
});

const verifyEmailOtp = catchAsync(async (req, res) => {
  const { emailVerificationOtp } = req.body;
  const user = await userService.getUserById(req.user.id);

  if (!user) {
    return res.status(404).json({ message: 'User not found' });
  }

  if (user.emailVerificationOtp === emailVerificationOtp && user.emailVerificationOtpExpires > Date.now()) {
    user.isEmailVerified = true;
    user.emailVerificationOtp = undefined;
    user.emailVerificationOtpExpires = undefined;
    await user.save();
    return res.status(200).json({ message: 'Email verification OTP verified successfully', user });
  }
  return res.status(400).json({ message: 'Invalid or expired OTP' });
});
const googleLogin = async (req, res) => {
  const redirectUrl =
    "https://accounts.google.com/o/oauth2/v2/auth" +
    "?client_id=" + process.env.GOOGLE_CLIENT_ID +
    "&redirect_uri=" + process.env.GOOGLE_CALLBACK_URL +
    "&response_type=code" +
    "&scope=profile email";

  res.redirect(redirectUrl);
};
module.exports = {
  register,
  login,
  logout,
  refreshTokens,
  forgotPassword,
  resetPassword,
  sendVerificationEmail,
  verifyEmail,
  verifyEmailOtp,
  ForgetPasswordverifyOTP,
  forgotpasswordwithotp,
  CreateNewPassword,
  googleLogin,
  googleCallback,
  sendVerificationEmailotp,
  verifyEmailOtpForgetPassword,
};
