type Money = string

fn (a Money) + (b Money) Money {
	return Money(string(a) + '-' + string(b))
}

fn f(a Money, b Money) Money {
	c := a + b
	return c + a
}

fn main() {
	println(string(f(Money('a'), Money('b'))))
}
