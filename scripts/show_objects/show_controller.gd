@abstract
class_name ShowController extends Node

# TODO should show_state extend node and behaviors operate on that node
# or should behaviors be pure functions?
# do behaviors also expose a state?

@abstract
func command(state: ShowState) -> void
