type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn f[T](a T, b T) T {
	c := a + b
	return c - a
}

fn main() {
	println(int(f(Money(1), Money(2))))
}
