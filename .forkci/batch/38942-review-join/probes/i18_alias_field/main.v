struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

type Cells = Items

struct Holder {
	items Cells
}

fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}

fn main() {
	a := Holder{Cells(Items{[1]})}
	println(a in [Holder{Cells(Items{[1]})}])
	println(a in [Holder{Cells(Items{[2]})}])
}
