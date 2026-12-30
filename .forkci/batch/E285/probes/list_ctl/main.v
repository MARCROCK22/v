type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn f(l []Money) Money {
	x := l[0] + l[1]
	return x - l[0]
}

fn main() {
	println(int(f([Money(1), Money(2)])))
}
