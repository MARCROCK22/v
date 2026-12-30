type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn (m Money) half() Money {
	return Money(int(m) / 2)
}

fn f(a Money, b Money) Money {
	c := a + b
	return c.half()
}

fn main() {
	println(int(f(Money(1), Money(2))))
}
