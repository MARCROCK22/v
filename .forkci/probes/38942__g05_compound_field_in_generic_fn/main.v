struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

struct Total[T] {
mut:
	price T
}

fn (mut t Total[T]) add(value T) {
	t.price += value
}

fn main() {
	mut t := Total[Price]{Price{1}}
	t.add(Price{2})
	println(t.price.cents)
}
