struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

type Money = Price

fn (a Money) + (b Money) Money {
	return Money(Price{a.cents + b.cents + 1})
}

struct V {
	list []Money
}

fn (a V) == (b V) bool {
	mut left := a.list.clone()
	left[0] += Money(Price{1})
	return left[0].cents == b.list[0].cents + 2
}

fn main() {
	println(V{[Money(Price{1})]} in [V{[Money(Price{1})]}])
	println(V{[Money(Price{1})]} in [V{[Money(Price{2})]}])
}
