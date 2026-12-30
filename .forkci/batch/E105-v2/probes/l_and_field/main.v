type Value = int | string

struct Config {
	value Value
}

fn run(config Config) {
	if config.value is string && config.value.len == 3 {
		println('yes')
	}
}

fn main() {
	run(Config{
		value: 'abc'
	})
}
