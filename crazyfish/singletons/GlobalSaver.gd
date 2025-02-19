extends Node

var SAVE_PATH = "user://CrazyFishData.save"

var save_dict = {
	"opt_sfx" : true,
	"opt_music" : true,
	"is_google_user" : false
}

var hasAdBlock = null;

func _ready():
	read()

func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var dataFile = FileAccess.open(SAVE_PATH, FileAccess.READ)
		var data = dataFile.get_var()
		if(data.has("opt_sfx")):
			save_dict["opt_sfx"] = data["opt_sfx"]
		else:
			save_dict["opt_sfx"] = true
		if(data.has("opt_music")):
			save_dict["opt_music"] = data["opt_music"]
		else:
			save_dict["opt_music"] = true
		
		dataFile.close()

func save():
	var dataFile = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	dataFile.store_var(save_dict)
	#TODO
	#GPSS.save_player_data()
	dataFile.close()

func setScore(pScore):
	if(typeof(pScore) != TYPE_INT):
		pScore = int(pScore)
	if save_dict["Best_score"] < pScore:
		save_dict["Best_score"] = pScore
		#TODO
		#GPSS.submitScore(pScore)
		save()

func getScore():
	return save_dict["Best_score"]

func setGoogleUser(isGoogleUser):
	save_dict["is_google_user"] = isGoogleUser

var rangLetters = ["", "K", "M", "B", "T"]

func convertToMetricString(intScore):
	var rang = 0
	return reccRangNumber(intScore, rang)

func reccRangNumber(intScore, rang):
	intScore = int(intScore)
	var score = intScore / 1000
	var decimals = intScore % 1000
	decimals = decimals/100
	var strRet = ""
	if(score >= 1):
		strRet += str(score)
		if(decimals > 1):
			strRet += "." + str(decimals)
		rang+=1
		if((score / 1000) >= 1 ):
			return reccRangNumber(score, rang)
		else:
			return str(score) + "." + str(decimals) + rangLetters[rang]
	return str(intScore)
