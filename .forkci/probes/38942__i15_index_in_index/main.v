struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Outer {
	items Items
}

fn (o Outer) [] (i int) int {
	return o.items[i]
}

struct Holder {
	outer Outer
}

fn (a Holder) == (b Holder) bool {
	return a.outer[0] == b.outer[0]
}

fn main() {
	a := Holder{Outer{Items{[1]}}}
	println(a in [Holder{Outer{Items{[1]}}}])
	println(a in [Holder{Outer{Items{[2]}}}])
}
