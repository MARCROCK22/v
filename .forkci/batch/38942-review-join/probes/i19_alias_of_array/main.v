type Items = []int

fn (items Items) [] (i int) int {
	return items.len * 10 + i
}

struct Holder {
	items Items
}

fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}

fn main() {
	a := Holder{Items([1])}
	println(a in [Holder{Items([1])}])
	println(a in [Holder{Items([2, 3])}])
}
