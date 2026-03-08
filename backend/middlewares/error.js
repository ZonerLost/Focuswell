const mongoose = require('mongoose');
const httpStatus = require('http-status');
const config = require('../config/config');
const logger = require('../config/logger');
const ApiError = require('../utils/ApiError');

const errorConverter = (err, req, res, next) => {
  let error = err;
  if (!(error instanceof ApiError)) {
    let statusCode = httpStatus.INTERNAL_SERVER_ERROR;
    let message = 'Internal Server Error';
    
    if (error.statusCode && typeof error.statusCode === 'number') {
      statusCode = error.statusCode;
    } else if (error instanceof mongoose.Error) {
      statusCode = httpStatus.BAD_REQUEST;
    }
    
    if (error.message) {
      message = error.message;
    }
    
    error = new ApiError(statusCode, message, false, err.stack);
  }
  next(error);
};

// eslint-disable-next-line no-unused-vars
const errorHandler = (err, req, res, next) => {
  let statusCode = 500;
  let message = 'Internal Server Error';

  if (err && typeof err === 'object') {
    if (typeof err.statusCode === 'number' && err.statusCode > 0) {
      statusCode = err.statusCode;
    }
    if (typeof err.message === 'string' && err.message.trim()) {
      message = err.message;
    }
  }

  if (config.env === 'production' && err?.isOperational === false) {
    statusCode = 500;
    message = 'Internal Server Error';
  }

  res.locals.errorMessage = message;

  const response = {
    code: statusCode,
    message,
    ...(config.env === 'development' && { stack: err?.stack }),
  };

  if (config.env === 'development') {
    logger.error(err);
  }

  res.status(statusCode).send(response);
};

module.exports = {
  errorConverter,
  errorHandler,
};
