extends Node

const SAVE_PATH = "user://CrazyFishData.save"

var save_dict = {
	"opt_sfx" : true,
	"opt_music" : true,
	"is_google_user" : false
}

var has_ad_block = null;

const range_letters = ["", "K", "M", "B", "T"]


func _ready():
	read()


func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		var data = data_file.get_var()
		if(data.has("opt_sfx")):
			save_dict["opt_sfx"] = data["opt_sfx"]
		else:
			save_dict["opt_sfx"] = true
		if(data.has("opt_music")):
			save_dict["opt_music"] = data["opt_music"]
		else:
			save_dict["opt_music"] = true
		
		data_file.close()


func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(save_dict)
	#TODO
	#GPSS.save_player_data()
	data_file.close()


func setScore(p_score):
	if(typeof(p_score) != TYPE_INT):
		p_score = int(p_score)
	if save_dict["best_score"] < p_score:
		save_dict["best_score"] = p_score
		#TODO
		#GPSS.submitScore(p_score)
		save()


func get_score():
	return save_dict["best_score"]


func set_google_user(is_google_user):
	save_dict["is_google_user"] = is_google_user
	

func convert_to_metric_string(int_score):
	var rangee = 0
	return rec_number_rangee(int_score, rangee)


func rec_number_rangee(int_score, range):
	int_score = int(int_score)
	var score = int_score / 1000
	var decimals = int_score % 1000
	decimals = decimals/100
	var str_ret = ""
	if(score >= 1):
		str_ret += str(score)
		if(decimals > 1):
			str_ret += "." + str(decimals)
		range+=1
		if((score / 1000) >= 1 ):
			return rec_number_rangee(score, range)
		else:
			return str(score) + "." + str(decimals) + range_letters[range]
	return str(int_score)
