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
	println(apply(2, |x| apply(x, fn [n] (y int) int {
		return y + n
	})))
}
