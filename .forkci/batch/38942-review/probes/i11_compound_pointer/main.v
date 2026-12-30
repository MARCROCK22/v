struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

struct Order {
	price Price
}

fn raise(p &Price) {
	unsafe {
		*p += Price{3}
	}
}

fn (a Order) == (b Order) bool {
	x := a.price
	raise(&x)
	return x.cents == b.price.cents + 3
}

fn main() {
	a := Order{Price{1}}
	println(a in [Order{Price{1}}])
	println(a in [Order{Price{2}}])
}
