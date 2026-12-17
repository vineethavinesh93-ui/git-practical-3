#!/bin/bash
# SHIFT-5: Login, "Remember me" and password reset (ShiftMate)
# Stub of the auth API calls used in smoke tests.

MAX_ATTEMPTS=5
LOCK_MINUTES=15
RESET_TOKEN_TTL_MIN=30
REMEMBER_ME_DAYS=30

login() {
  echo "POST /api/auth/login email=$1 remember=${2:-false}"
}

forgot_password() {
  echo "POST /api/auth/forgot email=$1 (token valid $RESET_TOKEN_TTL_MIN min)"
}
