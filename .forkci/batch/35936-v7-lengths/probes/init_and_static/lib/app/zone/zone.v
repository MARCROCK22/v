module zone

import lib.zone

pub const seed = 7

const table = make_table()

fn make_table() []int {
	return [zone.seed, seed]
}

fn init() {
	zone.note('app ')
}

pub fn text() string {
	return '${zone.text()}${table}'
}
