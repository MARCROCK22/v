type Value = int | string

const value = Value('abc')

fn run() {
	assert value is string && value.len == 3 && value[0] == `a`
	println('ok')
}

fn main() {
	run()
}
