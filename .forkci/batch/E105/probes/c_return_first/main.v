type Value = int | string

const value = Value('abc')

fn run() int {
	return match value {
		string { value.len }
		int { value + 1 }
	}
}

fn main() {
	println(run())
}
