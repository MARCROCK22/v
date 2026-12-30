type Value = int | string

const value = Value('abc')
const other = Value(7)

fn run() {
	if value is string && other is int && value.len + other == 10 {
		println('yes')
	}
}

fn main() {
	run()
}
