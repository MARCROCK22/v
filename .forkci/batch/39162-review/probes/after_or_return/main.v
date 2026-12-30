type Value = int | string

const value = Value('abc')

fn run() {
	if value !is string || value.len != 3 {
		return
	}
	println(value.len)
	println(value[0] == `a`)
}

fn main() {
	run()
}
