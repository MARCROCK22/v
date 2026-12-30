type Value = int | string

fn run(value Value) {
	match value {
		int { println(value + 1) }
		string { println(value + '!') }
		else { println('other') }
	}
}

fn main() {
	run(Value('abc'))
}
