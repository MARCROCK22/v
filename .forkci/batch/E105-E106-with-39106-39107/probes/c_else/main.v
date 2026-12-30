type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println(value + 1) }
		string { println(value + '!') }
		else { println('other') }
	}
}

fn main() {
	run()
}
