type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn f(a Money, b Money) Money {
	c := a + b
	g := fn [c] (x Money) Money {
		return c - x
	}
	return g(a)
}

fn main() {
	println(int(f(Money(1), Money(2))))
}
