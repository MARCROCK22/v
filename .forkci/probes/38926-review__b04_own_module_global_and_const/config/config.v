@[has_globals]
module config

pub __global counter = 1

pub __global table = [5]

pub fn bump() {
	config.counter++
}
