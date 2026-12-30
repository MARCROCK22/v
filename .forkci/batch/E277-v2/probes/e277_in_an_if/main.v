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

fn main() {
	n := 1
	println(apply(2, |x| if x > 1 { apply(3, |y| y + n) } else { 0 }))
}
