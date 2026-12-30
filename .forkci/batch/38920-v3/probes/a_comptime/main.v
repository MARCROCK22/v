module main

import m


fn main() {
	c := m.Sub{x: 9}
	$for f in m.Sub.fields { println((c).$(f.name)) }
}
