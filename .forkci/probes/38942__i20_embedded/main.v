struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Holder {
	Items
}

fn (a Holder) == (b Holder) bool {
	return a.Items[0] == b.Items[0]
}

fn main() {
	a := Holder{Items{[1, 2]}}
	b := Holder{Items{[1, 3]}}
	c := Holder{Items{[2, 2]}}
	println(a in [b])
	println(a in [c])
}
