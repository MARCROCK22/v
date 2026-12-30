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

fn main() {
	mut left := [Money(Price{1})]
	left[0] += Money(Price{1})
	println(left[0].cents)
}
