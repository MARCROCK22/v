type Value = int | string

const value = Value('abc')

fn run() {
	x := if value is string && value.len == 3 { 1 } else { 0 }
	println(x)
}

fn main() {
	run()
}
