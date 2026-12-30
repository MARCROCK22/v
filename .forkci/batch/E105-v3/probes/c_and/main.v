type Value = int | string

const value = Value('abc')

fn run() {
	if value is string && value.len == 3 {
		println('yes')
	}
}

fn main() {
	run()
}
