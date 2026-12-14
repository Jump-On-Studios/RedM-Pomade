author "JUMP ON studios : https://jumpon-studios.com"
documentation "https://docs.jumpon-studios.com"
version "1.0.1"
package_id "7877954"

fx_version "cerulean"

rdr3_warning "I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships."

game "rdr3"
lua54 "yes"


shared_scripts {
	"@jo_libs/init.lua",
	"config.lua",
}

client_scripts {
	"client/client.lua",
}

server_scripts {
	"@oxmysql/lib/MySQL.lua",
	"server/server.lua",
}

jo_libs {
	"version-checker",
	"callback",
	"framework",
	"component",
	"notification"
}
