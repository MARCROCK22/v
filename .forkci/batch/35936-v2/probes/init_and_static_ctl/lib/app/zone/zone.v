module zone

import lib.zone as outer

pub const seed = 7

const table = make_table()

fn make_table() []int {
	return [outer.seed, seed]
}

fn init() {
	outer.note('app ')
}

pub fn text() string {
	return '${outer.text()}${table}'
}
