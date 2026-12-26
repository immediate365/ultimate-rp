/*
# impl.cpp

As with the header, this is the actual implementation of the plugin's
functionality with no AMX specific code or includes.

Including `common.hpp` for access to `logprintf` is useful for debugging but for
production debug logging, it's best to use a dedicated logging library such as
log-core by maddinat0r.
*/

#include "impl.hpp"
#include "auth.h"

std::string Impl::RandomString(int n) 
{ 
    static const char alphabet[60] = { 
        '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
        'a', 'b', 'c', 'd', 'e', 'f', 'g', 
        'h', 'i', 'j', 'k', 'm', 'n',  
        'o', 'p', 'q', 'r', 's', 't', 'u', 
        'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C',
        'D', 'E', 'F', 'G', 'H', 'J', 'K',
        'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S',
        'T', 'U', 'V', 'W', 'X', 'Y', 'Z'
    }; 

    std::string res;

    for (int i = 0; i < n; i++)  
        res = res + alphabet[rand() % 60]; 

    return res;
} 

int Impl::RandomRange(int min, int max)
{
    std::uniform_int_distribution<int> distribution(min, max - 1);
    return distribution(rng);
}

std::string Impl::generate2FASecret(const std::string& key) {	
    return Encoding::Base32Encode(key);
}
uint32_t Impl::generateToken(const std::string& secret) {
    return auth::generateToken(secret);
}
