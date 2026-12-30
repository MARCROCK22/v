type Value = int | string

__global value = Value('abc')

fn main() {
	match value {
		int { println(value + 1) }
		string { println(value.len) }
	}
	if value is string && value.len == 3 {
		println(value)
	}
}
