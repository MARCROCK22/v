type Value = int | string

const value = Value('abc')

fn run() {
	assert value is string && value.len == 3
	println('ok')
}

fn main() {
	run()
}
