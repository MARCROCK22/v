import lib

type Money = string

fn (a Money) + (b Money) Money {
	return Money(string(a) + '-' + string(b))
}

fn main() {
	println(string(lib.f(Money('a'), Money('b'))))
}
