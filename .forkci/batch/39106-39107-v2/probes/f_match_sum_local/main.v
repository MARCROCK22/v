type Value = int | string

fn main() {
	value := Value('abc')
	x := match value {
		int { value + 1 }
		string { value.len }
	}
	println(x)
}
