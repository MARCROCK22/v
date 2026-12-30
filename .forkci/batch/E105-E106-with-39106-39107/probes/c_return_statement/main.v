type Value = int | string

const value = Value('abc')

fn run() int {
	match value {
		int { return value + 1 }
		string { return value.len }
	}
}

fn main() {
	println(run())
}
