struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

struct Order {
	price Price
}

fn (a Order) == (b Order) bool {
	mut x := {
		'a': a.price
	}
	x['a'] += Price{3}
	return x['a'].cents == b.price.cents + 3
}

fn main() {
	a := Order{Price{1}}
	println(a in [Order{Price{1}}])
	println(a in [Order{Price{2}}])
}
