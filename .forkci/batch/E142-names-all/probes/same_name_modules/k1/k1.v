module k1

import m

pub fn make() int {
	value := m.Box1{}
	return value.call(1)
}
