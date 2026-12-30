import lib

type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn (a Money) == (b Money) bool {
	return int(a) % 2 == int(b) % 2
}

fn main() {
	println(lib.f(Money(1), Money(2)))
}
