type Value = int | string

fn run(values []Value) {
	match values[1] {
		int { println('int') }
		string { println('string') }
	}
}

fn main() {
	run([Value(1), 'abc'])
}
