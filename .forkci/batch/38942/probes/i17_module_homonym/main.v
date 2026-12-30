module main

import cells

struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Holder {
	items Items
}

fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}

struct Other {
	items cells.Items
}

fn (a Other) == (b Other) bool {
	return a.items[0] == b.items[0]
}

fn main() {
	a := Holder{Items{[1, 2]}}
	b := Holder{Items{[1, 3]}}
	c := Holder{Items{[2, 2]}}
	println(a in [b])
	println(a in [c])
	o := Other{cells.Items{[1, 2]}}
	println(o in [Other{cells.Items{[1, 3]}}])
}
