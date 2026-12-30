type Value = int | string

fn run(value Value) {
	x := match value {
		int { value + 1 }
		string { value.len }
	}
	println(x)
}

fn main() {
	run(Value('abc'))
}
