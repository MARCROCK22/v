struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

struct Items {
mut:
	list []Price
}

fn (items Items) [] (i int) Price {
	return items.list[i]
}

fn (mut items Items) []= (i int, value Price) {
	items.list[i] = value
}

struct Holder {
	items Items
}

fn (a Holder) == (b Holder) bool {
	mut x := Items{a.items.list.clone()}
	x[0] += Price{3}
	return x.list[0].cents == b.items.list[0].cents + 3
}

fn main() {
	a := Holder{Items{[Price{1}]}}
	println(a in [Holder{Items{[Price{1}]}}])
	println(a in [Holder{Items{[Price{2}]}}])
}
