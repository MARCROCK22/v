type Value = int | string

struct Config {
	value Value
}

const config = Config{
	value: 'abc'
}

fn run() {
	match config.value {
		int { println(config.value + 1) }
		string { println(config.value.len) }
	}
}

fn main() {
	run()
}
