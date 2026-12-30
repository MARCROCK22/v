type Value = int | string

const value = Value('abc')

fn run() {
	local := Value('abc')
	if local !is string || local.len != 3 {
		return
	}
	println(local.len)
	println(local[0] == `a`)
}

fn main() {
	run()
}
