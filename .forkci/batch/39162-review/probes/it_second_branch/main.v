type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println('int') }
		string { println([1, 2].map(it + value.len)) }
	}
}

fn main() {
	run()
}
