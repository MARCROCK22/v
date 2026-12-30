module main

import re

fn main() {
	mut versions := ['a', 'b', 'c']
	versions.reverse_in_place()
	p := &versions
	println(re.pick(versions.clone()))
	println(versions.map(it + 'x'))
	println(p.len)
}
