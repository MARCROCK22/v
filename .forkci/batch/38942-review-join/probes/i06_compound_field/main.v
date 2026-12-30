struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

struct Order {
	price Price
}

struct Total {
mut:
	price Price
}

fn (a Order) == (b Order) bool {
	mut x := Total{a.price}
	x.price += Price{3}
	return x.price.cents == b.price.cents + 3
}

fn main() {
	a := Order{Price{1}}
	println(a in [Order{Price{1}}])
	println(a in [Order{Price{2}}])
}
