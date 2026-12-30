module k6

import m

pub fn make() int {
	value := m.Box6{}
	return value.call(1)
}
