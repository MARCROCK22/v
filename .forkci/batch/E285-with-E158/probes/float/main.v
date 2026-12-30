import lib

type Money = f64

fn (a Money) + (b Money) Money {
	return Money(f64(a) + f64(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(f64(a) - f64(b) - 21)
}

fn main() {
	println(f64(lib.f(Money(1), Money(2))))
}
