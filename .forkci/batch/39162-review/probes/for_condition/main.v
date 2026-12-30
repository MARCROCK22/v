type Value = int | string

const value = Value('abc')

fn run() {
	mut n := 0
	for value is string && value.len > n && value[n] != `c` {
		n++
	}
	println(n)
}

fn main() {
	run()
}
