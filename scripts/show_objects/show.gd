class_name Show

var commands: Array[ShowState]

func _init(cmds: Array[ShowState]) -> void:
	self.commands = cmds

func duplicate(deep := false) -> Show:
	return Show.new(self.commands.duplicate(deep))

func group(show: Show) -> void:
	var bigger: Array[ShowState]
	var smaller: Array[ShowState]
	var zero_state = show.commands[0].zero()
	
	if len(self.commands) > len(show.commands):
		bigger = self.commands
		smaller = show.commands
	else:
		bigger = show.commands
		smaller = self.commands
	
	for i in len(bigger):
		if zero_state.is_equal(bigger[i]):
			bigger[i] = smaller[i]
		elif not zero_state.is_equal(smaller[i]):
			bigger[i].add(smaller[i])
	
	self.commands = bigger
	
	
func sequence(show: Show) -> void:
	self.commands.append(show.commands)	

func loop(times: int) -> void:
	var show = self.duplicate(true)
	for i in times:
		self.commands.append_array(show.commands.duplicate(true))
	
