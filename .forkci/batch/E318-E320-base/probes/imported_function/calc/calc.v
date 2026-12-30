module calc

import helper

const create = helper.build

pub fn get() int {
	return create() + create(n: 6)
}
