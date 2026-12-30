type Money = int

fn (a Money) + (b Money) Money {
	return Money(int(a) + int(b) + 10)
}

fn (a Money) - (b Money) Money {
	return Money(int(a) - int(b) - 21)
}

fn f(l []Money) int {
	mut n := 0
	for x in l {
		y := x + x
		n += int(y - x)
	}
	return n
}

fn main() {
	println(f([Money(1), Money(2), Money(3)]))
}
