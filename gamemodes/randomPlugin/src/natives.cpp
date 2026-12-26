/*
# natives.cpp

This source file contains the bridge between natives and implementations. I
prefer to keep the actual implementation separate. The implementation contains
no instances of `cell` or `AMX*` and is purely C++ and external library code.
The code here acts as the translation between AMX data types and native types.
*/

#include "natives.hpp"

cell Natives::MyFunction(AMX* amx, cell* params) {
    logprintf("Hello world!");
    return 0;
}

cell Natives::trueRandom(AMX* amx, cell* params)
{
	return rand() % params[1];
}

cell Natives::trueRandomRange(AMX* amx, cell* params)
{
    return params[1] + rand() % (params[2] - params[1]);
}
