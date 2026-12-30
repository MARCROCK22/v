struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

fn (a Price) % (b Price) Price {
	return Price{a.cents % b.cents}
}

fn (a Price) ** (b Price) Price {
	mut n := 1
	for _ in 0 .. b.cents {
		n *= a.cents
	}
	return Price{n}
}

struct Order {
	price Price
}

fn (a Order) == (b Order) bool {
	mut x := [a.price]
	x[0] %= Price{10}
	x[0] **= Price{2}
	return x[0].cents == b.price.cents * b.price.cents
}

fn main() {
	a := Order{Price{1}}
	println(a in [Order{Price{1}}])
	println(a in [Order{Price{2}}])
}
