type Value = int | string

const value = Value('abc')

fn run() int {
	return match value {
		int { value + 1 }
		string { value.len }
	}
}

fn main() {
	println(run())
}
