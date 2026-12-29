@[has_globals]
module zone

pub const limit = 5
pub const names = ['x', 'y']

__global zone_counter = 10

struct State {
mut:
	label string
}

__global holder = State{
	label: 'outer'
}

pub fn size() int {
	return 1
}

pub fn bump() string {
	zone_counter++
	mut h := &holder
	h.label += '!'
	return h.label + zone_counter.str()
}
