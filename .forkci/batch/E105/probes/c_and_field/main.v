type Value = int | string

struct Config {
	value Value
}

const config = Config{
	value: 'abc'
}

fn run() {
	if config.value is string && config.value.len == 3 {
		println('yes')
	}
}

fn main() {
	run()
}
