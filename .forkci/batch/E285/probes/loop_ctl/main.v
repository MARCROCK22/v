type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn f(l []Money) Money {
	mut sum := l[0]
	for i in 1 .. l.len {
		sum = sum + l[i]
	}
	return sum
}

fn main() {
	println(int(f([Money(1), Money(2), Money(3)])))
}
