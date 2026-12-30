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
	offset := Offset{10}
	println(convert([1, 3], |values| values.map(|v| offset.add(v))))
}
