#if defined _urp_included
	#endinput
#endif
#define _urp_included


// Ultimate RP C++ plugin natives

native trueRandom(max); // returns rand of (max) - 1
native trueRandomRange(min, max); // returns rand of (max-min) + min
native genCharString(size, destination[], max_len = sizeof(destination)); // 0-9, a-z, A-Z of length size

native createSecret(destination[], max_len = sizeof(destination)); // create a base32 encoded secret and return it in dest
native verifyTOTP(secret[], value); // Checks if value entered matches the secret-encrypted gen value.