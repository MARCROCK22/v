type Value = int | string

const value = Value('abc')

const limit = 5

fn run() {
	if (value is string && value.len == 3) || limit > 9 {
		println('yes')
	}
	if value is string && (value.len == 1 || value[0] == `a`) && value.len == 3 {
		println('yes')
	}
}

fn main() {
	run()
}
