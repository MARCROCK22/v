type Value = int | string

const value = Value('abc')

fn run() {
	if value is string && (value as string).len == 3 && value.len == 3 {
		println('yes')
	}
}

fn main() {
	run()
}
