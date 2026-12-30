struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Holder {
	items Items
}

fn (h Holder) str() string {
	return 'h${h.items[0]}'
}

fn main() {
	h := Holder{Items{[1]}}
	dump(h)
}
