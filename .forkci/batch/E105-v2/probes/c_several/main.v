type Value = bool | int | string

const value = Value('abc')

fn run() {
	match value {
		bool { println('bool') }
		int, string { println('one of two: ${value}') }
	}
}

fn main() {
	run()
}
