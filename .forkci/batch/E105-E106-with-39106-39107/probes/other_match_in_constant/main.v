type Value = int | string

const value = Value('abc')
const size = match value {
	int { value + 1 }
	string { value.len }
}
const long = value is string && value.len > 2

fn main() {
	println(size)
	println(long)
}
