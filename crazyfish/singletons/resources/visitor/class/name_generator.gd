class_name NameGenerator

static var FIRST_NAMES = [
	"Alex", "Jake", "Logan",
	"Ethan", "Ryan", "Chris",
	"David", "Sam", "Kevin",
	"Lucas", "Noah", "Liam",
	"Ben", "Max", "Tyler",
	"Tom", "Eric", "Jason",
	"Matt", "Nathan", "Adam",
	"Jack", "Oliver", "Paul",
	"Josh", "Owen", "Zach",
	"Aaron", "Brian", "Scott",
	"Shawn", "Victor", "Travis",
	"Carter", "Blake", "Dylan",
	"Mason", "Jordan", "Austin",
	"Caleb", "Tyson", "Hunter",
	"Jared", "Evan", "Patrick",
	"Justin", "Corey", "Shane",
	"Troy", "Brandon", "Colin",
	"Grant", "Damian", "Leo"
]

static var LAST_NAMES = [
	"Fishman", "McBait", "Hookson",
	"Reelford", "Gilligan", "Salmono",
	"Tunaheim", "Snappers", "Codwell",
	"Mackerley", "Pikeman", "Troutman",
	"Haddockson", "Crabber", "Lobstero",
	"Oysterson", "Seaborn", "Baitwell",
	"Netsmith", "Harpoons", "Rodgers",
	"Bobberson", "Waveley", "Sailfin",
	"Buoysen", "Floatman", "Deepsea",
	"Castello", "Driftman", "Trawler",
	"Marlinson", "Finsley", "Deckard",
	"Chummer", "Krillton", "Seaworth",
	"Fisherino", "Scaley", "Tidewell",
	"Blubbers", "Reefman", "Shoalton",
	"Coralstein", "Bubbleson", "Planktonic",
	"Whaley", "Krakenberg", "Stormfin"
]

static func get_random_name():
	return FIRST_NAMES.pick_random() + " ." + LAST_NAMES.pick_random()
