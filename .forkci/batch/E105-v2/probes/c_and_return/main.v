type Value = int | string

const value = Value('abc')

fn run() bool {
	return value is string && value.len == 3
}

fn main() {
	println(run())
}
