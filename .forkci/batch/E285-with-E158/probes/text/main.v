import lib

type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn (m Money) str() string {
	return '${int(m)} cents'
}

fn main() {
	println(lib.f(Money(1), Money(2)))
}
