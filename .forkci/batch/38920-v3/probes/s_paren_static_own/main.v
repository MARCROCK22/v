module main

import m

struct T {}

fn T.make() int {
	return 3
}

fn main() {
	println((T).make())
}
