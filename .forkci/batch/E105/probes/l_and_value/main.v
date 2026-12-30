type Value = int | string

fn run(value Value) {
	x := value is string && value.len == 3
	println(x)
}

fn main() {
	run(Value('abc'))
}
