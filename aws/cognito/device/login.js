// AWS Amplify v6 gen1 docs: https://docs.amplify.aws/gen1/javascript/start/

// Secure Token Management:
// Encrypts authentication tokens using AES-GCM encryption before storing them in session storage.
// Uses Web Crypto API for secure token generation and management.

// Device Remembering:
// Allows users to skip MFA on trusted devices by remembering the device after successful authentication.
// Devices will be remembered for 30 days.

// Lockout Protection:
// Prevents brute force attacks by locking accounts after 5 failed attempts for 5 minutes.

// MFA Support:
// Handles SMS codes, TOTP (authenticator apps), and email verification codes.

// Secure Cleanup:
// Properly clears all authentication data on logout or when explicitly requested.

// Development Mode:
// http://localhost:5173/?debug - stays on login page
// http://localhost:5173/?status - stays on login page


import {Amplify} from 'aws-amplify';
import {
    confirmSignIn,
    fetchAuthSession,
    fetchDevices,
    forgetDevice,
    getCurrentUser,
    rememberDevice,
    signIn,
    signOut
} from 'aws-amplify/auth';

// Configuration
const AMPLIFY_CONFIG = {
    Auth: {
        // 'USER_SRP_AUTH' is mandatory when using Remember Device.
        authenticationFlowType: 'USER_SRP_AUTH',
        Cognito: {
            region: 'eu-west-1',
            userPoolId: 'eu-west-1_0h0t1OmCU',
            userPoolClientId: 'h8c3lsmj5b2pddvfbke2io14h',
            // MFA is primarily enforced by Cognito user pool policies server-side and is not needed here, added here only for clarity.
            mfa: {
                status: 'on',
                totpEnabled: true,
                smsEnabled: true,
                emailEnabled: true
            },
            loginWith: {
                username: true,
                email: false
            },
        },
        allowGuestAccess: false,
        // secure cookies, lax: the cookie will not be sent with unsafe cross-site requests.
        cookieStorage: {
            domain: window.location.hostname,
            path: '/', expires: 365,
            sameSite: 'lax',
            secure: window.location.protocol === 'https:'
        }
    }
};

Amplify.configure(AMPLIFY_CONFIG);


// Security configuration
const MAX_LOGIN_ATTEMPTS = 5;
const LOCKOUT_TIME_MS = 15 * 60 * 1000; // 15 minutes

const SECURITY_CONFIG = {
    // Federated authentication via OneLogin OIDC
    providerType: ['OIDC'],
    providerName: 'Persgroep',
    responseType: 'code',
    // Authorization endpoint for your user pool.
    authority: 'https://cognito-idp.eu-west-1.amazonaws.com/eu-west-1_0h0t1OmCU',
    // Optional: your domain endpoint.
    cognitoDomain: 'test-dpd.auth.eu-west-1.amazoncognito.com',
    // Your web portal URL (for redirects after login).
    portalUrl: 'https://test.plan.distributie.dpgmedia.cloud/',
    // Cognito App Client ID.
    clientId: 'h8c3lsmj5b2pddvfbke2io14h',
    // Scope for secure login - adjust as needed
    scope: 'aws.cognito.signin.user.admin email groups name openid phone profile',

    // Flag for using PKCE - recommended true for production. Current bug prevents the portal to load after redirect (portal has to use this PKCE)
    // Set to false to use standard redirect
    usePKCE: false,

    maxLoginAttempts: MAX_LOGIN_ATTEMPTS,
    lockoutTime: LOCKOUT_TIME_MS,

    // Development settings
    isDevelopment: (() => {
        const hostname = window.location.hostname;
        const port = window.location.port;

        const isDev = (
            hostname === 'localhost' ||
            hostname === '127.0.0.1' ||
            hostname.endsWith('.local') ||      // Local domains
            hostname.includes('dev.') ||        // Dev subdomains
            port === '3000' ||                  // Portal dev ports
            port === '5173'                     // vite dev default
        );
        console.warn('Development:', isDev + ' - currently running !INSECURE! use only for development purposes, set DEBUG to false for production!');

        return isDev;
    })()
};


// Only for testing (insecure) - set to false for production
const DEBUG = true;

function debugLog(message, ...args) {
    if (DEBUG) console.log('SECURE_AMPLIFY:', message, ...args);
}


// Use secure token management
class SecureTokenManager {
    async init() {
        await this.initializeEncryption();
    }

    async initializeEncryption() {
        try {
            let keyData = sessionStorage.getItem('tokenKey');
            if (!keyData) {
                const key = await crypto.subtle.generateKey(
                    {name: 'AES-GCM', length: 256},
                    true,
                    ['encrypt', 'decrypt']
                );
                const exported = await crypto.subtle.exportKey('raw', key);
                const b64 = btoa(String.fromCharCode(...new Uint8Array(exported)));
                sessionStorage.setItem('tokenKey', b64);
                keyData = b64;
            }

            const keyBytes = new Uint8Array(atob(keyData).split('').map(c => c.charCodeAt(0)));
            this.encryptionKey = await crypto.subtle.importKey('raw', keyBytes, {name: 'AES-GCM'}, false, [
                'encrypt',
                'decrypt'
            ]);
        } catch (e) {
            console.error('Encryption initialization failed:', e);
            throw e;
        }
    }

    async encryptTokens(tokenData) {
        if (!this.encryptionKey) {
            console.warn('No encryption key, storing tokens in plain text (less secure)');
            return tokenData;
        }

        try {
            const encoder = new TextEncoder();
            const data = encoder.encode(JSON.stringify(tokenData));

            const iv = crypto.getRandomValues(new Uint8Array(12));
            const encrypted = await crypto.subtle.encrypt({name: 'AES-GCM', iv}, this.encryptionKey, data);

            return {
                encrypted: btoa(String.fromCharCode(...new Uint8Array(encrypted))),
                iv: btoa(String.fromCharCode(...iv)),
                timestamp: Date.now()
            };
        } catch (error) {
            debugLog('Token encryption failed:', error);
            return tokenData;
        }
    }

    async decryptTokens(encryptedData) {
        if (!this.encryptionKey || !encryptedData?.encrypted) {
            return encryptedData || null;
        }

        try {
            const encryptedBytes = new Uint8Array(
                atob(encryptedData.encrypted)
                    .split('')
                    .map(c => c.charCodeAt(0))
            );
            const iv = new Uint8Array(
                atob(encryptedData.iv)
                    .split('')
                    .map(c => c.charCodeAt(0))
            );

            const decrypted = await crypto.subtle.decrypt({name: 'AES-GCM', iv}, this.encryptionKey, encryptedBytes);
            const decoder = new TextDecoder();
            return JSON.parse(decoder.decode(decrypted));
        } catch (error) {
            console.warn('Token decryption failed:', error);
            return null;
        }
    }

    async storeTokens(tokenData, storageType = 'sessionStorage') {
        try {
            const encryptedData = await this.encryptTokens(tokenData);
            const storage = storageType === 'localStorage' ? localStorage : sessionStorage;
            storage.setItem('secureAuthTokens', JSON.stringify(encryptedData));
            debugLog('Tokens stored securely with encryption');
            return true;
        } catch (error) {
            console.warn('Secure token storage failed:', error);
            return false;
        }
    }

    async getTokens(storageType = 'sessionStorage') {
        try {
            const storage = storageType === 'localStorage' ? localStorage : sessionStorage;
            const stored = storage.getItem('secureAuthTokens');
            if (!stored) return null;

            const encryptedData = JSON.parse(stored);
            return await this.decryptTokens(encryptedData);
        } catch (error) {
            console.warn('Secure token retrieval failed:', error);
            return null;
        }
    }

    isTokenValid(tokenData) {
        if (!tokenData?.expiresAt) return false;
        const now = Date.now();
        const buffer = 5 * 60 * 1000; // 5 minutes
        return tokenData.expiresAt > now + buffer;
    }

    clearTokens() {
        localStorage.removeItem('secureAuthTokens');
        sessionStorage.removeItem('secureAuthTokens');
        sessionStorage.removeItem('tokenKey');
        debugLog('All tokens cleared');
    }
}

// Initialize secure token manager
const tokenManager = new SecureTokenManager();
window.tokenManager = tokenManager;

// Helper function for token hash (hash full token)
async function generateTokenHash(token) {
    const encoder = new TextEncoder();
    const data = encoder.encode(token || '');
    const hashBuffer = await crypto.subtle.digest('SHA-256', data);
    const hashArray = Array.from(new Uint8Array(hashBuffer));
    return hashArray.map(b => b.toString(16).padStart(2, '0')).join('');
}

// PKCE Handler Class
class PKCEHandler {
    static generateCodeVerifier() {
        const array = new Uint8Array(32);
        crypto.getRandomValues(array);
        return this.base64URLEncode(array);
    }

    static async generateCodeChallenge(codeVerifier) {
        const encoder = new TextEncoder();
        const data = encoder.encode(codeVerifier);
        const digest = await crypto.subtle.digest('SHA-256', data);
        return this.base64URLEncode(new Uint8Array(digest));
    }

    // Base64 URL encode (without padding)
    static base64URLEncode(array) {
        return btoa(String.fromCharCode.apply(null, Array.from(array)))
            .replace(/\+/g, '-')
            .replace(/\//g, '_')
            .replace(/=/g, '');
    }

    // Initialize PKCE parameters
    static async initializePKCE() {
        const codeVerifier = this.generateCodeVerifier();
        const codeChallenge = await this.generateCodeChallenge(codeVerifier);

        debugLog('PKCE parameters generated:', {
            verifierLength: codeVerifier.length,
            challengeLength: codeChallenge.length
        });

        // Store verifier securely for later use
        sessionStorage.setItem('pkce_code_verifier', codeVerifier);

        return {
            codeVerifier,
            codeChallenge,
            codeChallengeMethod: 'S256'
        };
    }

    // Retrieve stored verifier
    static getStoredVerifier() {
        return sessionStorage.getItem('pkce_code_verifier');
    }

    // Clear PKCE data after use
    static clearPKCEData() {
        try {
            sessionStorage.removeItem('pkce_code_verifier');
            sessionStorage.removeItem('pkce_state');
            sessionStorage.removeItem('userInfo');
            debugLog('PKCE data cleared');
        } catch (error) {
            debugLog('PKCE data clear failed (non-critical):', error);
        }
    }
}


// Main authentication manager
class AuthenticationManager {
    constructor() {
        this.loginAttempts = parseInt(localStorage.getItem('loginAttempts') || '0');
        this.lastAttemptTime = parseInt(localStorage.getItem('lastAttemptTime') || '0');
    }

    isLockedOut() {
        if (this.loginAttempts >= SECURITY_CONFIG.maxLoginAttempts) {
            const timeSinceLastAttempt = Date.now() - this.lastAttemptTime;
            if (timeSinceLastAttempt < SECURITY_CONFIG.lockoutTime) {
                const remainingMinutes = Math.ceil((SECURITY_CONFIG.lockoutTime - timeSinceLastAttempt) / 60000);
                return {locked: true, remainingMinutes};
            } else {
                this.resetAttempts();
            }
        }
        return {locked: false};
    }

    recordFailedAttempt() {
        this.loginAttempts++;
        this.lastAttemptTime = Date.now();
        localStorage.setItem('loginAttempts', this.loginAttempts.toString());
        localStorage.setItem('lastAttemptTime', this.lastAttemptTime.toString());
    }

    resetAttempts() {
        this.loginAttempts = 0;
        localStorage.removeItem('loginAttempts');
        localStorage.removeItem('lastAttemptTime');
    }

    async login(username, password) {
        debugLog('Starting secure login for user:', username);

        const lockoutStatus = this.isLockedOut();
        if (lockoutStatus.locked) {
            throw new Error(`Account temporarily locked. Please wait ${lockoutStatus.remainingMinutes} more minutes.`);
        }

        try {
            const result = await signIn({username, password});

            debugLog('Attempting sign in for:', username);
            debugLog('Sign-in response:', {
                isSignedIn: result.isSignedIn,
                nextStep: result.nextStep
            });

            if (result.isSignedIn) {
                // Direct login - when device is remembered
                debugLog('SUCCESS: Direct login');
                this.resetAttempts();
                await this.ensureDeviceIsRemembered();
                return {
                    success: true,
                    result,
                    deviceRemembered: true,
                    message: 'Login successful'
                };
            }

            if (result.nextStep) {
                return await this.handleNextStep(result);
            }

            this.resetAttempts();

            return {success: true, result, deviceRemembered: false};
        } catch (error) {
            debugLog('Login failed:', error);
            if (this.shouldRecordFailure(error)) {
                this.recordFailedAttempt();
            }
            throw this.formatError(error);
        }
    }

    async handleNextStep(signInResult) {
        debugLog('Handling next step:', signInResult.nextStep);

        switch (signInResult.nextStep.signInStep) {
            case 'CONFIRM_SIGN_IN_WITH_SMS_CODE':
            case 'CONFIRM_SIGN_IN_WITH_TOTP_CODE':
                return await this.handleMFAChallenge(signInResult);

            case 'CONFIRM_SIGN_IN_WITH_EMAIL_CODE':
                return await this.handleEmailMFAChallenge(signInResult);

            case 'CONFIRM_SIGN_IN_WITH_NEW_PASSWORD_REQUIRED':
                return await this.handleNewPasswordChallenge();

            case 'CONFIRM_SIGN_IN_WITH_CUSTOM_CHALLENGE':
                return await this.handleCustomChallenge();

            default:
                throw new Error(`Unsupported sign-in step: ${signInResult.nextStep.signInStep}`);
        }
    }

    async handleMFAChallenge(signInResult) {
        const challengeType = signInResult.nextStep.signInStep;
        const mfaCode = await this.promptForMFA(challengeType);


        try {
            const result = await confirmSignIn({challengeResponse: mfaCode});
            debugLog('MFA challenge completed:', result);

            if (result.isSignedIn) {
                this.resetAttempts();
                await this.ensureDeviceIsRemembered();
                return {
                    success: true,
                    result,
                    deviceRemembered: false,
                    message: 'Login successful with MFA - device will be remembered'
                };
            }

            if (result.nextStep) {
                return await this.handleNextStep(result);
            }

            return {success: true, result, deviceRemembered: false};
        } catch (error) {
            debugLog('MFA challenge failed:', error);
            throw new Error('Invalid MFA code. Please try again.');
        }
    }

    async handleEmailMFAChallenge(signInResult) {
        debugLog('Handling email MFA challenge');


        const deliveryDetails = signInResult.nextStep.codeDeliveryDetails;
        let deliveryInfo = '';

        if (deliveryDetails?.destination) {
            deliveryInfo = ` (sent to ${deliveryDetails.destination})`;
        }

        const emailCode = await this.promptForEmailMFA(deliveryInfo);

        try {
            const result = await confirmSignIn({challengeResponse: emailCode});
            debugLog('Email MFA challenge completed:', result);

            if (result.isSignedIn) {
                this.resetAttempts();
                await this.ensureDeviceIsRemembered();
                return {
                    success: true,
                    result,
                    deviceRemembered: false,
                    message: 'Login successful with Email MFA - device will be remembered for future logins'
                };
            }

            if (result.nextStep) {
                return await this.handleNextStep(result);
            }

            return {success: true, result, deviceRemembered: false};
        } catch (error) {
            debugLog('Email MFA challenge failed:', error);
            throw new Error('Invalid email verification code. Please try again.');
        }
    }

    // If Cognito requires additional attributes during this step, pass them via options.userAttributes
    async handleNewPasswordChallenge() {
        const newPassword = await this.promptForNewPassword();

        try {
            const result = await confirmSignIn({
                challengeResponse: newPassword
            });

            debugLog('New password completed:', result);

            this.resetAttempts();
            await this.ensureDeviceIsRemembered();
            return {
                success: true,
                result,
                deviceRemembered: false,
                message: 'Password updated successfully'
            };
        } catch (error) {
            debugLog('New password challenge failed:', error);
            throw new Error('Failed to set new password: ' + (error?.message || 'Unknown error'));
        }
    }

    async handleCustomChallenge() {
        throw new Error('Custom challenges not implemented');
    }

    async ensureDeviceIsRemembered() {
        try {
            await rememberDevice();
            debugLog('Device marked as remembered');
        } catch (error) {
            debugLog('Failed to remember device (non-critical):', error);
        }
    }

    shouldRecordFailure(error) {
        const recordableErrors = [
            'NotAuthorizedException',
            'UserNotFoundException',
            'InvalidParameterException'
        ];
        if (!error) return false;
        const errorCode = error['code'] || error['name'] || '';
        return recordableErrors.includes(errorCode);
    }

    formatError(error) {
        const errorMessages = {
            NotAuthorizedException: 'Incorrect username or password.',
            UserNotFoundException: 'User does not exist.',
            UserNotConfirmedException: 'Please verify your email address before signing in.',
            PasswordResetRequiredException: 'Password reset is required.',
            TooManyRequestsException: 'Too many requests. Please wait before trying again.',
            LimitExceededException: 'Attempt limit exceeded. Please try again later.',
            TooManyFailedAttemptsException: 'Account temporarily locked due to too many failed attempts.'
        };

        if (!error) return new Error('Unknown error occurred');

        const errorCode = error['code'] || error['name'] || '';
        const message = errorMessages[errorCode] || error['message'] || 'Login failed. Please try again.';
        const newError = new Error(message);
        if (error['code']) newError['code'] = error['code'];
        if (error['name']) newError['name'] = error['name'];
        return newError;
    }

// UI prompts
    async promptForMFA(challengeType) {
        const message = challengeType === 'CONFIRM_SIGN_IN_WITH_SMS_CODE' ? 'Enter the SMS code sent to your phone:' : 'Enter your authenticator app code:';

        return new Promise((resolve, reject) => {
            const code = prompt(message);
            if (code && code.trim()) resolve(code.trim());
            else reject(new Error('MFA code is required'));
        });
    }

    async promptForEmailMFA(deliveryInfo = '') {
        const message = `Enter the verification code from your email${deliveryInfo}:`;

        return new Promise((resolve, reject) => {
            const code = prompt(message);
            if (code && code.trim()) {
                resolve(code.trim());
            } else {
                reject(new Error('Email verification code is required'));
            }
        });
    }

    async promptForNewPassword() {
        return new Promise((resolve, reject) => {
            const password = prompt('Enter your new password:');
            if (password && password.length >= 8) {
                resolve(password);
            } else {
                reject(new Error(
                    `Password must meet the following requirements:
    - At least 8 characters long
    - Contains at least one lowercase letter
    - Contains at least one uppercase letter
    - Contains at least one number
    - Contains at least one special character`
                ));
            }
        });
    }

    async getCurrentUser() {
        try {
            const user = await getCurrentUser();
            debugLog('Current user retrieved:', user.username);
            return user;
        } catch (error) {
            debugLog('No current user:', error?.message);
            return null;
        }
    }

    async getUserDevices() {
        try {
            const devices = await fetchDevices();
            debugLog('User devices:', devices.length);
            return devices || [];
        } catch (error) {
            debugLog('Failed to fetch devices:', error);
            return [];
        }
    }

    async fetchAuthSession() {
        try {
            const session = await fetchAuthSession();
            debugLog('Session retrieved, tokens present:', !!session.tokens);
            return session;
        } catch (error) {
            debugLog('Session error:', error.message);
            return null;
        }
    }

    async signInWithOneLogin() {
        debugLog('Starting OneLogin federated sign-in...');

        try {
            // Store the login method
            sessionStorage.setItem('loginMethod', 'onelogin');

            // Cognito OAuth URL
            const oauthUrl = this.buildOneLoginAuthUrl();
            debugLog('Redirecting to OneLogin via Cognito OAuth:', oauthUrl);

            window.location.href = oauthUrl;

        } catch (error) {
            debugLog('OneLogin sign-in error:', error);
            sessionStorage.removeItem('loginMethod');
            throw new Error('OneLogin sign-in failed: ' + (error?.message || 'Unknown error'));
        }
    }

    buildOneLoginAuthUrl() {
        const redirectUri = SECURITY_CONFIG.portalUrl;
        const baseUrl = `https://${SECURITY_CONFIG.cognitoDomain}/oauth2/authorize`;

        const params = new URLSearchParams({
            response_type: SECURITY_CONFIG.responseType,
            client_id: SECURITY_CONFIG.clientId,
            redirect_uri: redirectUri,
            scope: SECURITY_CONFIG.scope,
            identity_provider: SECURITY_CONFIG.providerName,
            state: this.generateState()
        });

        const fullUrl = `${baseUrl}?${params.toString()}`;

        // Open a debug window
        const debugWindow = window.open('', 'DebugWindow', 'width=600,height=500,scrollbars=yes,resizable=yes');
        debugWindow.document.documentElement.innerHTML = `
        <!DOCTYPE html>
        <html lang="en-US">
            <head>
                <title>Authentication Status</title>
                <style>
                    body { font-family: 'Courier New', monospace; font-size: 12px; line-height: 1.4; padding: 2vw; }
                    pre { white-space: pre-wrap; word-wrap: break-word; }
                button { padding: 1vw 2vw margin: 1vw .5vw; }
            </style>
        </head>
        <body>
            <h2 style="font-family: 'Arial' ,serif">OneLogin OAuth Debug Information</h2>

            <div class="field">
                <div class="label" style="font-weight: 600;">Portal URL from SECURITY_CONFIG:</div>
                <div class="value">${SECURITY_CONFIG.portalUrl}</div>
            </div>
            <br>
            <div class="field">
                <div class="label" style="font-weight: 600;">Redirect URI being sent:</div>
                <div class="value">${redirectUri}</div>
            </div>
            <br>
            <div class="field">
                <div class="label" style="font-weight: 600;">Provider Name:</div>
                <div class="value">${SECURITY_CONFIG.providerName}</div>
            </div>
            <br>
            <div class="field">
                <div class="label" style="font-weight: 600;">Client ID:</div>
                <div class="value">${SECURITY_CONFIG.clientId}</div>
            </div>
            <br>
            <div class="field">
                <div class="label" style="font-weight: 600;">Cognito Domain:</div>
                <div class="value">${SECURITY_CONFIG.cognitoDomain}</div>
            </div>
            <br>
            <div class="field">
                <div class="label" style="font-weight: 600;">Full OAuth URL:</div>
                <div class="value">${fullUrl}</div>
            </div>

            <br>

            <button onclick="navigator.clipboard.writeText('${fullUrl}').then(() => alert('URL copied!')).catch(() => prompt('Copy this URL:', '${fullUrl}'))">
                Copy Full URL
            </button>

            <button onclick="window.close()">Close</button>
        </body>
        </html>
    `;

        // Wait a moment then ask to continue
        setTimeout(() => {
            const proceed = confirm('Debug window opened. Check the values and click OK to continue with redirect.');
            if (!proceed) {
                debugWindow.close();
                throw new Error('OneLogin redirect cancelled by user');
            }
            debugWindow.close();
        }, 1000);

        return fullUrl;
    }

    generateState() {
        const state = Math.random().toString(36).substring(2, 15);
        sessionStorage.setItem('oauth_state', state);
        return state;
    }

    async handleFederatedCallback() {
        debugLog('Handling federated authentication callback...');

        try {
            try {
                const urlParams = new URLSearchParams(window.location.search);
                const code = urlParams.get('code');
                const state = urlParams.get('state');
                const storedState = sessionStorage.getItem('oauth_state');

                // Validate state parameter
                if (state && storedState && state !== storedState) {
                    throw new Error('Invalid state parameter - possible CSRF attack');
                }

                if (code) {
                    debugLog('Authorization code received, exchanging for tokens...');

                    // Let Amplify handle the token exchange by checking current user
                    // The tokens should already be set by Cognito after the redirect
                    const user = await getCurrentUser();

                    if (user) {
                        debugLog('Federated authentication successful:', user.username);

                        // Clean up the URL
                        const cleanUrl = window.location.origin + window.location.pathname;
                        window.history.replaceState({}, document.title, cleanUrl);

                        // Clear OAuth state
                        sessionStorage.removeItem('oauth_state');

                        await this.ensureDeviceIsRemembered();

                        return {
                            success: true,
                            result: {isSignedIn: true},
                            deviceRemembered: false,
                            loginMethod: 'onelogin',
                            message: 'OneLogin authentication successful'
                        };
                    }
                }

                // Check current user after the redirect
                const user = await getCurrentUser();

                if (user) {
                    debugLog('Federated authentication successful:', user.username);

                    // Ensure device is remembered for future logins
                    await this.ensureDeviceIsRemembered();

                    const loginMethod = sessionStorage.getItem('loginMethod') || 'onelogin';

                    return {
                        success: true,
                        result: {isSignedIn: true},
                        deviceRemembered: false,
                        loginMethod: loginMethod,
                        message: 'OneLogin authentication successful'
                    };
                } else {
                    throw new Error('No user found after federated authentication');
                }

            } catch (error) {
                debugLog('Federated callback error:', error);
                sessionStorage.removeItem('loginMethod');
                throw new Error('Authentication callback failed: ' + (error?.message || 'Unknown error'));
            }
        } catch (error) {
            debugLog('No federated authentication found:', error.message);
            return null;
        }
    }

    async checkFederatedAuthStatus() {
        debugLog('Checking federated authentication status...');

        try {
            const user = await getCurrentUser();

            if (user) {
                debugLog('User is authenticated via federated login:', user.username);

                // Check if this was a OneLogin authentication
                const loginMethod = sessionStorage.getItem('loginMethod');

                if (loginMethod === 'onelogin') {
                    return {
                        success: true,
                        result: {isSignedIn: true},
                        deviceRemembered: false,
                        loginMethod: 'onelogin',
                        message: 'Already authenticated via OneLogin'
                    };
                }

                return {
                    success: true,
                    result: {isSignedIn: true},
                    deviceRemembered: false,
                    loginMethod: loginMethod || 'cognito',
                    message: 'Already authenticated'
                };
            }

            return null;

        } catch (error) {
            debugLog('No federated authentication found:', error.message);
            return null;
        }
    }

    async logout() {
        try {
            debugLog('Starting logout...');
            const loginMethod = sessionStorage.getItem('loginMethod') || 'cognito';
            await signOut();

            // Clear portal session data
            sessionStorage.removeItem('portal-auth-session');
            sessionStorage.removeItem('portal-authenticated');
            sessionStorage.removeItem('portal-auth-fallback');
            sessionStorage.removeItem('loginMethod');
            localStorage.removeItem('portalSession');

            // Clear all secure tokens
            tokenManager.clearTokens();
            debugLog('User signed out successfully');

            // Clear any PKCE data
            PKCEHandler.clearPKCEData();

            this.resetAttempts();

            // For OneLogin redirect to a global logout
            if (loginMethod === 'onelogin') {
                debugLog('OneLogin logout completed');
            }

            debugLog('Secure logout completed');
            return {success: true, message: 'Logged out successfully'};

        } catch (error) {
            debugLog('Logout error:', error);

            // Force cleanup even on error
            sessionStorage.removeItem('portal-auth-session');
            sessionStorage.removeItem('portal-authenticated');
            sessionStorage.removeItem('loginMethod');
            localStorage.removeItem('portalSession');
            tokenManager.clearTokens();

            throw new Error('Logout failed: ' + (error?.message || 'Unknown error'));
        }
    }


    async forgetCurrentDevice() {
        try {
            await forgetDevice();
            debugLog('Current device forgotten');
            return {success: true, message: 'Device forgotten successfully'};
        } catch (error) {
            debugLog('Failed to forget device:', error);
            throw new Error('Failed to forget device: ' + (error?.message || 'Unknown error'));
        }
    }


    async clearAllData() {
        try {
            try {
                await signOut();
            } catch (signOutError) {
                debugLog('Sign out error (continuing with cleanup):', signOutError);
            }


            // Clear localStorage keys related to auth
            const keysToRemove = [];
            for (let i = 0; i < localStorage.length; i++) {
                const key = localStorage.key(i);
                if (
                    key &&
                    (key.includes('aws-amplify') ||
                        key.includes('CognitoIdentityServiceProvider') ||
                        key.includes('amplify') ||
                        key.includes('login') ||
                        key.includes('pkce') ||
                        key.includes('portal'))
                ) {
                    keysToRemove.push(key);
                }
            }
            keysToRemove.forEach(key => localStorage.removeItem(key));

            // Clear session storage (PKCE and tokens)
            PKCEHandler.clearPKCEData();
            tokenManager.clearTokens();

            debugLog('All authentication data cleared');
            return {success: true, message: 'All data cleared successfully'};
        } catch (error) {
            console.warn('Error clearing data:', error);
            throw new Error('Failed to clear all data: ' + (error?.message || 'Unknown error'));
        }
    }


    async getDeviceDetails() {
        try {
            const devices = await fetchDevices();

            const deviceInfo = devices.map(device => {
                const createDate = device.createDate ? new Date(device.createDate) : null;
                const lastAuthDate = device.lastAuthenticatedDate ? new Date(device.lastAuthenticatedDate) : null;
                const lastModifiedDate = device.lastModifiedDate ? new Date(device.lastModifiedDate) : null;

                // Calculate days since creation (assuming 365 day retention)
                const daysSinceCreation = createDate
                    ? Math.floor((Date.now() - createDate.getTime()) / (1000 * 60 * 60 * 24))
                    : null;

                // Calculate estimated expiration (365 days from creation)
                const estimatedExpiration = createDate
                    ? new Date(createDate.getTime() + (365 * 24 * 60 * 60 * 1000))
                    : null;

                const daysUntilExpiration = estimatedExpiration
                    ? Math.floor((estimatedExpiration.getTime() - Date.now()) / (1000 * 60 * 60 * 24))
                    : null;

                return {
                    deviceKey: device.id,
                    deviceKeyShort: device.id ? device.id.substring(0, 12) + '...' : 'N/A',
                    deviceStatus: device.attributes?.device_status || 'unknown',
                    created: createDate ? createDate.toLocaleDateString() : 'Unknown',
                    lastAuth: lastAuthDate ? lastAuthDate.toLocaleDateString() : 'Unknown',
                    lastModified: lastModifiedDate ? lastModifiedDate.toLocaleDateString() : 'Unknown',
                    daysSinceCreation,
                    estimatedExpiration: estimatedExpiration ? estimatedExpiration.toLocaleDateString() : 'Unknown',
                    daysUntilExpiration: daysUntilExpiration > 0 ? daysUntilExpiration : (daysUntilExpiration === null ? null : 'Expired'),
                    isCurrentDevice: device.id === currentDeviceKey
                };
            });

            debugLog('Device details:', deviceInfo);
            return deviceInfo;

        } catch (error) {
            debugLog('Error fetching device details:', error);
            return [];
        }
    }


    async getDetailedStatus() {
        const lockoutStatus = this.isLockedOut();
        const loginMethod = sessionStorage.getItem('loginMethod') || 'cognito';

        try {
            const user = await this.getCurrentUser();
            const devices = user ? await this.getUserDevices() : [];
            const session = await this.fetchAuthSession();
            const deviceDetails = await this.getDeviceDetails();

            debugLog('Session structure:', {
                hasSession: !!session,
                hasTokens: !!session?.tokens,
                hasCredentials: !!session?.credentials,
                hasIdentityId: !!session?.identityId,
                sessionKeys: session ? Object.keys(session) : [],
                tokenKeys: session?.tokens ? Object.keys(session.tokens) : []
            });
            // For debug only, show session tokens details
            if (session?.tokens) {
                const tokenDebugInfo = {
                    accessToken: {
                        exists: !!session.tokens.accessToken,
                        length: session.tokens.accessToken ? session.tokens.accessToken.toString().length : 0,
                        preview: DEBUG && session.tokens.accessToken
                            ? `${session.tokens.accessToken.toString().substring(0, 6)}...${session.tokens.accessToken.toString().slice(-6)}`
                            : null,
                        payload: null,
                        expiration: null,
                        timeToExpiry: null
                    },
                    idToken: {
                        exists: !!session.tokens.idToken,
                        length: session.tokens.idToken ? session.tokens.idToken.toString().length : 0,
                        preview: DEBUG && session.tokens.idToken
                            ? `${session.tokens.idToken.toString().substring(0, 6)}...${session.tokens.idToken.toString().slice(-6)}`
                            : null,
                        payload: null,
                        expiration: null,
                        timeToExpiry: null
                    },
                };

                if (session.tokens.accessToken?.payload) {
                    const p = session.tokens.accessToken.payload;
                    tokenDebugInfo.accessToken.payload = {
                        username: p.username,
                        exp: p.exp,
                        iat: p.iat,
                        tokenUse: p.token_use,
                        scope: p.scope,
                        clientId: p.client_id
                    };
                    if (p.exp) {
                        const exp = p.exp;
                        const now = Math.floor(Date.now() / 1000);
                        const timeToExpiry = exp - now;
                        tokenDebugInfo.accessToken.expiration = new Date(exp * 1000).toISOString();
                        tokenDebugInfo.accessToken.timeToExpiry = {
                            seconds: timeToExpiry,
                            minutes: Math.floor(timeToExpiry / 60),
                            formatted: timeToExpiry > 0 ? `${Math.floor(timeToExpiry / 60)}m ${timeToExpiry % 60}s` : `expired ${Math.abs(timeToExpiry)}s ago`
                        };
                    }
                }

                if (session.tokens.idToken?.payload) {
                    const p = session.tokens.idToken.payload;
                    tokenDebugInfo.idToken.payload = {
                        username: p.username || p['cognito:username'],
                        email: p.email,
                        emailVerified: p.email_verified,
                        exp: p.exp,
                        iat: p.iat,
                        tokenUse: p.token_use
                    };
                    if (p.exp) {
                        const exp = p.exp;
                        const now = Math.floor(Date.now() / 1000);
                        const timeToExpiry = exp - now;
                        tokenDebugInfo.idToken.expiration = new Date(exp * 1000).toISOString();
                        tokenDebugInfo.idToken.timeToExpiry = {
                            seconds: timeToExpiry,
                            minutes: Math.floor(timeToExpiry / 60),
                            formatted: timeToExpiry > 0 ? `${Math.floor(timeToExpiry / 60)}m ${timeToExpiry % 60}s` : `expired ${Math.abs(timeToExpiry)}s ago`
                        };
                    }
                }

                debugLog('Enhanced Token details:', tokenDebugInfo);

                if (DEBUG) {
                    console.table({
                        'Access Token': {
                            exists: tokenDebugInfo.accessToken.exists,
                            length: tokenDebugInfo.accessToken.length,
                            expires: tokenDebugInfo.accessToken.expiration || 'Unknown',
                            timeLeft: tokenDebugInfo.accessToken.timeToExpiry?.formatted || 'Unknown',
                        },
                        'ID Token': {
                            exists: tokenDebugInfo.idToken.exists,
                            length: tokenDebugInfo.idToken.length,
                            expires: tokenDebugInfo.idToken.expiration || 'Unknown',
                            timeLeft: tokenDebugInfo.idToken.timeToExpiry?.formatted || 'Unknown'
                        },
                    });
                }
            }

            const rememberedDevices = (devices || []).filter(device => {
                if (!device)
                    return false;
                const status = device['attributes']['device_status']
                return status === 'valid';
            });
            debugLog('All remembered devices:', rememberedDevices)

            const isSessionValid = !!(session && session.tokens && (session.tokens.accessToken || session.tokens.idToken));

            return {
                isLoggedIn: !!user,
                username: user?.username || null,
                loginMethod: loginMethod,
                isFederatedLogin: loginMethod !== 'cognito',
                totalDevices: devices.length,
                rememberedDevices: rememberedDevices.length,
                currentDeviceRemembered: rememberedDevices.some(d => d && (d['deviceKey'] || d['DeviceKey'])),
                deviceDetails: deviceDetails,
                loginAttempts: this.loginAttempts,
                isLockedOut: lockoutStatus.locked,
                lockoutRemainingMinutes: lockoutStatus.remainingMinutes || 0,
                pkceEnabled: SECURITY_CONFIG.usePKCE,
                sessionValid: isSessionValid,
                hasSession: !!session,
                hasTokens: !!session?.tokens,
                hasCredentials: !!session?.credentials,
                hasIdentityId: !!session?.identityId,
                tokenInfo: session?.tokens
                    ? {
                        accessTokenExists: !!session.tokens.accessToken,
                        idTokenExists: !!session.tokens.idToken,
                        accessTokenExp: session.tokens.accessToken?.payload?.exp || null,
                        idTokenExp: session.tokens.idToken?.payload?.exp || null,
                        username: session.tokens.accessToken?.payload?.username || session.tokens.idToken?.payload?.email || null
                    }
                    : null,
                expiresIn: session?.tokens?.accessToken?.payload?.exp
                    ? session.tokens.accessToken.payload.exp - Math.floor(Date.now() / 1000)
                    : null
            };
        } catch (error) {
            debugLog('Error getting status:', error);
            return {
                isLoggedIn: false,
                username: null,
                loginMethod: loginMethod,
                isFederatedLogin: loginMethod !== 'cognito',
                totalDevices: 0,
                rememberedDevices: 0,
                currentDeviceRemembered: false,
                deviceDetails: [],
                loginAttempts: this.loginAttempts,
                isLockedOut: lockoutStatus.locked,
                lockoutRemainingMinutes: lockoutStatus.remainingMinutes || 0,
                pkceEnabled: SECURITY_CONFIG.usePKCE,
                sessionValid: false
            };
        }
    }
}


// PKCE Portal Integration Functions
async function redirectToPortal(authResult) {
    try {
        debugLog('Preparing secure portal redirect...');

        if (!SECURITY_CONFIG.usePKCE) {
            debugLog('PKCE disabled, using simple redirect fallback (less secure)');
            // Simple redirect fallback (same-origin recommended).
            const currentUser = await getCurrentUser();
            const session = await fetchAuthSession();

            const accessToken = session.tokens?.accessToken?.toString() || null;
            const idToken = session.tokens?.idToken?.toString() || null;

            const tokenData = {
                username: currentUser.username,
                userId: currentUser.userId,
                loginTime: new Date().toISOString(),
                isAuthenticated: true,
                deviceRemembered: authResult.deviceRemembered || false,
                loginMethod: authResult.deviceRemembered ? 'device_remembered' : 'mfa_completed',
                accessToken,
                idToken,
                expiresAt: session.tokens?.accessToken?.payload?.exp ? session.tokens.accessToken.payload.exp * 1000 : null,
                issuedAt: session.tokens?.accessToken?.payload?.iat ? session.tokens.accessToken.payload.iat * 1000 : null,
                sessionId: crypto.randomUUID(),
                authMethod: 'amplify-cognito',
                cognitoRegion: 'eu-west-1',
                userPoolId: 'eu-west-1_0h0t1OmCU',
                tokenHash: accessToken ? await generateTokenHash(accessToken) : null
            };

            const stored = await tokenManager.storeTokens(tokenData, 'sessionStorage');
            if (!stored) {
                console.warn('Token storage failed, proceeding with simple redirect');
            }

            const portalSessionId = crypto.randomUUID();

            const portalSession = {
                sessionId: portalSessionId,
                username: currentUser.username,
                deviceRemembered: authResult.deviceRemembered,
                loginTime: tokenData.loginTime,
                hasSecureTokens: stored
            };

            localStorage.setItem('portalSession', JSON.stringify(portalSession));

            // Store minimal flags before redirect
            sessionStorage.setItem('portal-auth-session', JSON.stringify(tokenData));
            sessionStorage.setItem('portal-authenticated', 'true');

            debugLog('Authentication data stored for portal:', {
                username: tokenData.username,
                expiresAt: tokenData.expiresAt ? new Date(tokenData.expiresAt).toLocaleString() : 'Unknown',
                sessionId: tokenData.sessionId
            });

            // Single redirect
            window.location.href = SECURITY_CONFIG.portalUrl;

        } else {
            const pkce = await PKCEHandler.initializePKCE();

            const state = PKCEHandler.generateCodeVerifier();
            sessionStorage.setItem('pkce_state', state);

            const currentUser = await getCurrentUser();
            const userInfo = {
                username: currentUser.username,
                loginTime: new Date().toISOString(),
                deviceRemembered: authResult.deviceRemembered,
                state
            };
            sessionStorage.setItem('userInfo', JSON.stringify(userInfo));

            const authUrl = new URL(`https://${SECURITY_CONFIG.cognitoDomain}/oauth2/authorize`);
            authUrl.searchParams.set('response_type', 'code');
            authUrl.searchParams.set('client_id', SECURITY_CONFIG.clientId);
            authUrl.searchParams.set('redirect_uri', SECURITY_CONFIG.redirectUri);
            authUrl.searchParams.set('scope', SECURITY_CONFIG.scope);
            authUrl.searchParams.set('state', state);
            authUrl.searchParams.set('code_challenge', pkce.codeChallenge);
            authUrl.searchParams.set('code_challenge_method', pkce.codeChallengeMethod);

            debugLog('Redirecting to secure authorization URL:', authUrl.toString().substring(0, 100) + '...');
            window.location.href = authUrl.toString();
        }
    } catch (error) {
        console.warn('Error preparing PKCE redirect:', error);


        sessionStorage.setItem('portal-authenticated', 'true');
        sessionStorage.setItem(
            'portal-auth-fallback',
            JSON.stringify({
                username: 'unknown',
                loginTime: new Date().toISOString(),
                error: error.message
            })
        );

        alert('Authentication successful, redirecting to portal...');
        window.location.href = SECURITY_CONFIG.portalUrl;
    }
}


// Initialize the authentication system
const auth = new AuthenticationManager();

// Main event handlers
document.addEventListener('DOMContentLoaded', function () {
    debugLog('Currently using Amplify v6 authentication system for secure login.');

    setTimeout(async () => {
        try {
            const urlParams = new URLSearchParams(window.location.search);
            const skipRedirect = urlParams.has('debug') || urlParams.has('status') || urlParams.has('login');

            console.log('=== Auto-Redirect Debug ===');
            debugLog('Skip redirect:', skipRedirect);

            // Check debug mode
            if (skipRedirect) {
                debugLog('DEBUG MODE: Skipping ALL authentication checks and redirects');
                return;
            }

            debugLog('Normal mode: proceeding with authentication checks...');

            // Do these checks if NOT in debug mode
            const federatedAuth = await auth.checkFederatedAuthStatus();
            if (federatedAuth?.success) {
                debugLog('Found existing federated authentication');
                await redirectToPortal(federatedAuth);
                return;
            }

            // Check for callback from federated provider
            if (urlParams.has('code') || urlParams.has('token')) {
                debugLog('Detected authentication callback, processing...');
                try {
                    const callbackResult = await auth.handleFederatedCallback();
                    if (callbackResult?.success) {
                        await redirectToPortal(callbackResult);
                        return;
                    }
                } catch (error) {
                    debugLog('Callback processing failed:', error);
                    alert('Authentication callback failed: ' + error.message);
                }
            }

            // Check regular status
            const status = await auth.getDetailedStatus();
            if (status.isLoggedIn) {
                debugLog('User already logged in, redirecting to portal:', status.username);
                await redirectToPortal({
                    success: true,
                    result: {isSignedIn: true},
                    deviceRemembered: status.currentDeviceRemembered
                });
            }

        } catch (error) {
            console.warn('Initial status check failed:', error);
        }
    }, 500);

    const loginForm = document.getElementById('login-form');
    if (loginForm) {
        loginForm.addEventListener('submit', async e => {
            e.preventDefault();
            e.stopPropagation();

            const username = document.getElementById('username')?.value?.trim();
            const password = document.getElementById('password')?.value;

            if (!username || !password) {
                alert('Please enter both username and password');
                return;
            }

            const submitButton = document.getElementById('signin-button');
            const originalText = submitButton.textContent;
            submitButton.disabled = true;
            submitButton.textContent = 'Secure sign in...';

            try {
                const result = await auth.login(username, password);
                debugLog('Login successful, preparing secure portal access...');

                document.getElementById('username').value = '';
                document.getElementById('password').value = '';

                await redirectToPortal(result);
            } catch (error) {
                debugLog('Login error:', error);
                alert('Login failed: ' + error.message);

            } finally {
                submitButton.disabled = false;
                submitButton.textContent = originalText;
            }
        });


        // Add OneLogin button handler
        document.getElementById('onelogin-signin-button')?.addEventListener('click', async e => {
            e.preventDefault();
            e.stopPropagation();

            const submitButton = document.getElementById('onelogin-signin-button');
            const originalText = submitButton?.textContent || 'Sign In with OneLogin';

            if (submitButton) {
                submitButton.disabled = true;
                submitButton.textContent = 'Redirecting to OneLogin...';
            }

            try {
                await auth.signInWithOneLogin();
            } catch (error) {
                debugLog('OneLogin sign-in error:', error);
                alert('OneLogin sign-in failed: ' + error.message);
            } finally {
                if (submitButton) {
                    submitButton.disabled = false;
                    submitButton.textContent = originalText;
                }
            }
        });
    }


    document.getElementById('logout-btn')?.addEventListener('click', async e => {
        e.preventDefault();
        e.stopPropagation();
        if (!confirm('Are you sure you want to log out?')) return;
        try {
            const result = await auth.logout();
            alert(result.message);
        } catch (error) {
            alert('Logout failed: ' + error.message);
        }
    });


    document.getElementById('forget-device-btn')?.addEventListener('click', async e => {
        e.preventDefault();
        e.stopPropagation();
        if (!confirm('Forget this device? You will need MFA on next login.')) return;

        debugLog('Forgetting device...');

        try {
            const result = await auth.forgetCurrentDevice();
            alert(result.message);
        } catch (error) {
            alert('Error forgetting device: ' + error.message);
        }
    });


// Only for development, disable for production
    function showStatusInNewWindow(content) {
        const newWindow = window.open('', 'StatusWindow', 'width=600,height=500,scrollbars=yes,resizable=yes');
        newWindow.document.documentElement.innerHTML = `
        <!DOCTYPE html>
        <html lang="en-US">
            <head>
                <title>Authentication Status</title>
                <style>
                    body { font-family: 'Courier New', monospace; font-size: 12px; line-height: 1.4; padding: 20px; }
                    pre { white-space: pre-wrap; word-wrap: break-word; }
                </style>
            </head>
            <body>
                <pre>${content}</pre>
            </body>
        </html>
    `;
    }

// Check status button handler
    document.getElementById('check-status-btn')?.addEventListener('click', async e => {
        e.preventDefault();
        e.stopPropagation();

        try {
            if (DEBUG) {
                const status = await auth.getDetailedStatus();

                let message = `== Session ==\n`
                message += `Login Status: ${status.isLoggedIn ? 'Logged In' : 'Logged Out'}\n`;
                message += `Session Valid: ${status.sessionValid ? 'Valid' : 'Invalid'}\n\n`;

                message += `== User info ==\n`;
                message += `Username: ${status.username || 'N/A'}\n`;
                message += `Total Devices: ${status.totalDevices}\n`;
                message += `Remembered Devices: ${status.rememberedDevices}\n`;
                message += `Current Device Key: ${currentDeviceKey}\n`;
                message += `\n== Device Details ==\n`;
                if (status.deviceDetails && status.deviceDetails.length > 0) {
                    status.deviceDetails.forEach((device, index) => {
                        message += `Device ${index + 1}:\n`;
                        message += `  Key: ${device.deviceKeyShort}\n`;
                        message += `  Status: ${device.deviceStatus}\n`;
                        message += `  Created: ${device.created}\n`;
                        message += `  Last Auth: ${device.lastAuth}\n`;
                        message += `  Days Since Creation: ${device.daysSinceCreation || 'Unknown'}\n`;
                        message += `  Estimated Expiration: ${device.estimatedExpiration}\n`;
                        message += `  Days Until Expiration: ${device.daysUntilExpiration || 'Unknown'}\n`;
                        message += `  Is Current Device: ${device.isCurrentDevice ? 'Yes' : 'No'}\n`;
                    });
                } else {
                    message += `No device details available.\n`;
                }

                message += `Check Console logs for full device details and attributes.\n\n`;

                message += `== Security status ==\n`;
                message += `Failed Login Attempts: ${status.loginAttempts}/${MAX_LOGIN_ATTEMPTS}\n`;
                message += `Account Locked: ${status.isLockedOut ? `Yes (${status.lockoutRemainingMinutes} min remaining)` : 'No'}\n`;
                message += `PKCE Enabled: ${status.pkceEnabled ? 'Yes' : 'No'}\n`;
                message += `OAuth Enabled: ${status.pkceEnabled ? 'Yes' : 'No'}\n\n`;

                message += `== Session debug info ==\n`;
                message += `Has Session: ${status.hasSession ? 'Yes' : 'No'}\n`;
                message += `Has Tokens: ${status.hasTokens ? 'Yes' : 'No'}\n`;

                message += `\n== Token info ==\n`;
                if (status.tokenInfo) {
                    message += `Access Token: ${status.tokenInfo.accessTokenExists ? 'Present' : 'Missing'}\n`;
                    message += `ID Token: ${status.tokenInfo.idTokenExists ? 'Present' : 'Missing'}\n`;

                    if (status.tokenInfo.accessTokenExp) {
                        const expDate = new Date(status.tokenInfo.accessTokenExp * 1000);
                        message += `Access Token Expires: ${expDate.toLocaleString()}\n`;
                        const now = Math.floor(Date.now() / 1000);
                        const expiresIn = status.tokenInfo.accessTokenExp - now;
                        if (expiresIn > 0) {
                            const minutes = Math.floor(expiresIn / 60);
                            const seconds = expiresIn % 60;
                            message += `Token Expires In: ${minutes}m ${seconds}s\n`;
                        } else {
                            message += `Token Expires In: Expired ${Math.abs(expiresIn)}s ago\n`;
                        }
                    } else {
                        message += `Access Token Expires: Unknown\n`;
                        message += `Token Expires In: Unknown\n`;
                    }
                } else {
                    message += `No token details available.\n`;
                }

                message += `Check Console logs for enhanced token details.\n`;

                showStatusInNewWindow(message);
            }
        } catch (error) {
            const errorMessage = `Error checking status: ${error.message}\n\nStack: ${error.stack}`;
            if (DEBUG) {
                console.error('Status check error:', error);
                alert(errorMessage);
            } else {
                alert('Error checking status: ' + error.message);
            }
        }
    });

// Clear all button handler
    document.getElementById('clear-all-btn')?.addEventListener('click', async (e) => {
        e.preventDefault();
        e.stopPropagation();

        if (!confirm('Clear ALL authentication data? This will sign you out and forget all devices.')) {
            return;
        }

        try {
            const result = await auth.clearAllData();
            alert(result.message);
        } catch (error) {
            alert("Error clearing data: " + error.message);
        }
    });
});

// Portal token validation function
window.validatePortalTokens = async function () {
    try {
        const portalSession = localStorage.getItem('portalSession');
        if (!portalSession) return {
            valid: false,
            reason: 'No portal session'
        };

        const session = JSON.parse(portalSession);
        if (!session.hasSecureTokens) return {
            valid: false,
            reason: 'No secure tokens available',
        };

        const tokenData = await tokenManager.getTokens('sessionStorage');
        if (!tokenData) return {
            valid: false,
            reason: 'Failed to decrypt tokens'
        };

        if (!tokenManager.isTokenValid(tokenData)) return {
            valid: false,
            reason: 'Tokens expired'
        };

        if (tokenData.accessToken) {
            const currentHash = await generateTokenHash(tokenData.accessToken);
            if (currentHash !== tokenData.tokenHash) return {
                valid: false,
                reason: 'Token integrity check failed'
            };
        }

        return {
            valid: true,
            user: {
                username: tokenData.username,
                userId: tokenData.userId
            },
            tokens: {
                accessToken: tokenData.accessToken,
                idToken: tokenData.idToken,
            },
            deviceRemembered: tokenData.deviceRemembered,
            loginTime: tokenData.loginTime
        };
    } catch (error) {
        console.warn('Token validation failed:', error);
        return {
            valid: false,
            reason: 'Validation error: ' + error.message
        };
    }
};

function getCurrentDeviceKeyFromStorage() {
    try {
        for (let i = 0; i < localStorage.length; i++) {
            const k = localStorage.key(i) || '';
            if (k.includes('CognitoIdentityServiceProvider') && k.endsWith('.deviceKey')) {
                return localStorage.getItem(k);
            }
        }
    } catch (e) {
        console.warn('Error reading device key from storage:', e);
    }
    return null;
}

const currentDeviceKey = getCurrentDeviceKeyFromStorage();
debugLog('Current device key from storage:', currentDeviceKey);

// Fetch and log one device key
async function sampleRawDevices(limit = 3) {
    try {
        const devices = await fetchDevices();
        const list = Array.isArray(devices) ? devices : (devices?.[devices] || []);
        const samples = list.slice(0, limit).map((d, i) => {
            const createDate = d.createDate ? new Date(d.createDate).toLocaleString() : 'Unknown';
            const lastAuth = d.lastAuthenticatedDate ? new Date(d.lastAuthenticatedDate).toLocaleString() : 'Unknown';

            return {
                index: i,
                deviceKey: d.id ? d.id.substring(0, 12) + '...' : 'N/A',
                status: d.attributes?.value || 'unknown',
                created: createDate,
                lastAuthenticated: lastAuth,
                isCurrentDevice: d.id === currentDeviceKey,
                fullDeviceObject: d // For detailed inspection
            };
        });

        debugLog('Enhanced device sample:', samples);

        // Log device expiration estimates
        if (list.length > 0) {
            debugLog('Device expiration estimates (based on 365-day retention):');
            list.forEach((device, i) => {
                if (device.createDate) {
                    const createDate = new Date(device.createDate);
                    const expDate = new Date(createDate.getTime() + (365 * 24 * 60 * 60 * 1000));
                    const daysLeft = Math.floor((expDate.getTime() - Date.now()) / (1000 * 60 * 60 * 24));

                    debugLog(`Device ${i + 1}: Created ${createDate.toLocaleDateString()}, Expires ${expDate.toLocaleDateString()} (${daysLeft > 0 ? daysLeft + ' days left' : 'Expired ' + Math.abs(daysLeft) + ' days ago'})`);
                }
            });
        }

        return {count: list.length, samples};

    } catch (e) {
        console.warn('Failed to fetch devices:', e);
        return {error: e?.message || String(e)};
    }
}

// Collect remembered devices
await sampleRawDevices();

// Export to window for console debugging (only when DEBUG is true)
if (DEBUG) {
    window.AmplifyAuth = auth;
    debugLog('Amplify v6 authentication system ready.');
}
