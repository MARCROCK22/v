type Value = int | string

const value = Value('abc')

fn run() {
	if value !is string || value.len != 3 {
		assert false
	}
	println(value.len)
	println(value[0] == `a`)
}

fn main() {
	run()
}
