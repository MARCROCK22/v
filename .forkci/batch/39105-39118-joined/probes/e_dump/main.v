module main

import m


fn main() {
	c := m.conf
	dump((c).n)
	dump((m).size)
	assert (c).n == 8
}
