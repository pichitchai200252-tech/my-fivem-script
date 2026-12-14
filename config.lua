Config                            = {}

Config.DrawDistance               = 100.0
Config.MarkerType                 = 1
Config.MarkerSize                 = { x = 1.5, y = 1.5, z = 0.5 }
Config.MarkerColor                = { r = 50, g = 50, b = 204 }

Config.EnablePlayerManagement     = true
Config.EnableArmoryManagement     = true
Config.EnableESXIdentity          = true -- enable if you're using esx_identity
Config.EnableNonFreemodePeds      = true -- turn this on if you want custom peds

Config.EnableHandcuffTimer        = true -- enable handcuff timer? will unrestrain player after the time ends
Config.HandcuffTimer              = 30 * 60000 -- 10 mins

Config.EnableJobBlip              = false -- enable blips for colleagues, requires esx_society

Config.MaxInService               = -1
Config.Locale                     = 'en'

Config.CouncilStations = {

	Council = {

		Blip = {
			Coords  = vector3(-552.44, -191.75, 38.22),
			Sprite  = 437,
			Display = 4,
			Scale   = 0.8,
			Colour  = 0
		},

		Vehicles = {
			
			{
				Spawner = vector3(-554.81, -242.27, 36.87),
				InsideShop = vector3(-396.03, -175.68, 65.89),
				SpawnPoints = {
					{ coords = vector3(-558.74, -247.67, 36.76), heading = 100.76, radius = 6.0 },
					{ coords = vector3(-548.98, -248.3, 36.52), heading = 36.83, radius = 6.0 }
				}
			}
		},

		Helicopters = {
			{
				Spawner = vector3(-574.1599731445312, -213.8999938964844, 38.22000122070312),
				InsideShop = vector3(-428.46, -118.19, 65.89),
				SpawnPoints = {
					{ coords = vector3(-457.28, -288.66, 78.17), heading = 21.65, radius = 10.0 }
				}
			}
		},

		BossActions = {
		},

		SearchInfoActions = {
		}

	}
}


Config.AuthorizedVehicles = {
	Shared = {
		-- { model = 'polc8', label = 'C8', price = 10000}
	},

	training = {
		{ model = 'skyline', label = 'skyliner34', price = 10000 }
	},

	standing = {
		{ model = 'skyline', label = 'skyliner34', price = 10000 }
	},

	vicepresident = {
		{ model = 'skyline', label = 'skyliner34', price = 10000 }
	},

	boss = {
		{ model = 'skyline', label = 'skyliner34', price = 10000 }
	}
}

Config.AuthorizedHelicopters = {
	training = {
		{ model = 'supervolito', label = 'supervolito', price = 10000 },
		{ model = 'seasparrow', label = 'seasparrow', price = 10000 }
	},

	standing = {
		{ model = 'supervolito', label = 'supervolito', price = 10000 },
		{ model = 'seasparrow', label = 'seasparrow', price = 10000 }
	},

	vicepresident = {
		{ model = 'supervolito', label = 'supervolito', price = 10000 },
		{ model = 'seasparrow', label = 'seasparrow', price = 10000 }
	},

	boss = {
		{ model = 'supervolito', label = 'supervolito', price = 10000 },
		{ model = 'seasparrow', label = 'seasparrow', price = 10000 }
	}
}

---------------------- ใช้คู่กับ จุดแต่งตัวสภา -------------------------
-- พื้นฐานทางร้าน jomjam shop ใช้ Fewthz_DutyV2 ในการ เข้าเวร - ออกเวร และ สภา กำหนดเอาเอง
---------------------- ใช้คู่กับ จุดแต่งตัวสภา -------------------------