module main

import items

fn main() {
	a := items.Holder{items.new([1, 2])}
	println(a in [items.Holder{items.new([1, 3])}])
	println(a in [items.Holder{items.new([2])}])
}
