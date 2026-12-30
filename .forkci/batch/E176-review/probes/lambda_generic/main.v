type Value = int | string

fn apply[T, U](item T, f fn (T) U) U {
	return f(item)
}

const value = Value('abc')

fn main() {
	if value is string {
		println(apply(4, |value| value + 1))
		println(value.len)
	}
}
