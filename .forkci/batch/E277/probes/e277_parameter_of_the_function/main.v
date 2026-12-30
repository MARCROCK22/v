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

fn run(xs []int, n int) []int {
	return convert(xs, |values| values.map(|v| v + n))
}

fn main() {
	println(run([1, 3], 1))
}
