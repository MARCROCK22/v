import config

struct Box {
mut:
	size int
	sides []int
}

fn new_box() ?Box {
	return Box{}
}

fn read(l &config.Limits) int {
	return l.size
}

fn main() {
	mut state := unsafe { config.state }
	state.n = 3
	config.state.bump()
	println(config.state.n)
	mut limits := config.limits
	limits.size = 3
	println(config.limits.size)
	println(limits.size)
	mut sides := config.sides.clone()
	sides << 3
	println(config.sides)
	println(sides)
	mut names := config.names.clone()
	names['b'] = 2
	println(config.names.len + names.len)
	config.counter = 3
	config.counter++
	config.glimits.size = 4
	config.glimits.sides << 4
	config.glimits.grow()
	println(config.counter)
	println(config.glimits)
	println(read(&config.limits) + read(config.limits) + config.limits.get())
	mut boxes := [Box{}]
	for mut config in boxes {
		config.size = 3
		config.sides << 3
	}
	println(boxes)
	if mut config := new_box() {
		config.size = 3
		println(config.size)
	}
}
