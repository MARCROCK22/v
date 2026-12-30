type Value = bool | int | string

fn run(value Value) {
	match value {
		bool { println('bool') }
		int, string { println('one of two: ${value}') }
	}
}

fn main() {
	run(Value('abc'))
}
