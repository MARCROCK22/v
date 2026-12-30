type Value = int | string

struct Config {
	value Value
}

fn run(config Config) {
	match config.value {
		int { println(config.value + 1) }
		string { println(config.value.len) }
	}
}

fn main() {
	run(Config{
		value: 'abc'
	})
}
