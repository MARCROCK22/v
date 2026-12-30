type Money = f64

fn (a Money) + (b Money) Money {
	return Money(f64(a) + f64(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(f64(a) - f64(b) - 21)
}

fn f(a Money, b Money) Money {
	c := a + b
	return c - a
}

fn main() {
	println(f64(f(Money(1), Money(2))))
}
