
/*---------------------------------------------------------------------------
	SQL information
	This script utilizes the MySQL plugin for data storage.
	MYSQL_HOSTNAME - The hostname to connect to.
	MYSQL_DATABASE - The name of the database.
	MYSQL_USERNAME - The username to authenticate to.
	MYSQL_PASSWORD - The password for the user.
---------------------------------------------------------------------------*/

#if defined BETA
		#define MYSQL_HOSTNAME  "127.0.0.1" // PLUX.
        #define MYSQL_DATABASE  "ulrp"
		#define MYSQL_USERNAME  "ultimate"
		#define MYSQL_PASSWORD  "REDACTED"
#else
		#define MYSQL_HOSTNAME  "127.0.0.1" // PLUX.
        #define MYSQL_DATABASE  "ulrp"
		#define MYSQL_USERNAME  "ultimate"
		#define MYSQL_PASSWORD  "REDACTED"
#endif