type Value = int | string

const value = Value('abc')

fn run() {
	if (value is string && value.len == 3) && value != 'x' {
		println('yes')
	}
}

fn main() {
	run()
}
