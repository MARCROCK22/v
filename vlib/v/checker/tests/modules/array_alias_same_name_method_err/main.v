module main

import names

type Items = []int

fn main() {
	items := Items([1, 2])
	println(items.last() + '!')
	println(names.make().last() + '!')
}
