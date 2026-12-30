type Value = int | string

const value = Value('abc')

fn show[T](x T) string {
	return match value {
		int { '${x} ${value + 1}' }
		string { '${x} ${value.len}' }
	}
}

fn main() {
	println(show(1))
	println(show(true))
}
