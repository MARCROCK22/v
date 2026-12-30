type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println('int') }
		string { println(['xy', 'z'].map(|value| value.len)) }
	}
}

fn main() {
	run()
}
