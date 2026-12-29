@[has_globals]
module zone

import lib.zone

pub const limit = 77
pub const names = [1, 2, 3]
const doubled = zone.limit * 2

__global inner_counter = 20

struct State {
mut:
	number int
	list   []int
}

__global holder = State{
	number: 4
}

fn same[T](value T) T {
	return value
}

fn show(n int) string {
	return n.str()
}

pub fn size() int {
	return 100
}

pub fn bump() string {
	inner_counter++
	mut h := &holder
	h.number++
	h.list << inner_counter
	return '${h.number} ${h.list}'
}

pub fn report() string {
	mut copied := zone.names.clone()
	copied << 'z'
	mut own := names.clone()
	own << 4
	f := zone.size
	return '${show(zone.limit)} ${show(limit)} ${zone.limit} ${zone.limit + 1} ${doubled} ${copied} ${own} ' +
		'${zone.size()} ${size()} ${f()} ${same(zone.bump())} ${same(bump())} ${same(zone.limit)}'
}
