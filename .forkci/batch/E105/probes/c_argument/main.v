type Value = int | string

const value = Value('abc')

fn run() {
	println(match value {
		int { value + 1 }
		string { value.len }
	})
}

fn main() {
	run()
}
