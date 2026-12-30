type Value = int | string

const value = Value('abc')

fn run() {
	x := value is string && value.len == 3
	println(x)
}

fn main() {
	run()
}
