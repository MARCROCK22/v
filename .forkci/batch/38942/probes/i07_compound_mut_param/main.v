struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

struct Order {
	price Price
}

fn raise(mut p Price) {
	p += Price{3}
}

fn (a Order) == (b Order) bool {
	mut x := a.price
	raise(mut x)
	return x.cents == b.price.cents + 3
}

fn main() {
	a := Order{Price{1}}
	println(a in [Order{Price{1}}])
	println(a in [Order{Price{2}}])
}
