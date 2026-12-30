module k4

import m

pub fn make() int {
	value := m.Box4{}
	return value.call(1)
}
