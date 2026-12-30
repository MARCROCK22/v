module main

import shape

@[if shape_on ?]
fn maybe() {
	println('called')
}

fn main() {
	println(1)
	maybe()
}
