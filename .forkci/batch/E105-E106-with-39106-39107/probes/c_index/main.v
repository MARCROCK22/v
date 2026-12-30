type Value = int | string

const values = [Value(1), 'abc']

fn run() {
	match values[1] {
		int { println('int') }
		string { println('string') }
	}
}

fn main() {
	run()
}
