@[has_globals]
module config

pub const size = 1

struct Config {
mut:
	size int
}

__global config Config

pub fn start() {
	config.size = 3
	config.size++
}

pub fn read() int {
	return config.size
}
