fn convert[T, R](values []T, f fn ([]T) R) R {
	return f(values)
}

fn apply(x int, f fn (int) int) int {
	return f(x)
}

struct Offset {
	by int
}

fn (o Offset) add(x int) int {
	return x + o.by
}

fn make(n int) fn (int) int {
	return |x| apply(3, |y| x + y + n)
}

fn main() {
	f := make(1)
	println(f(2))
}
