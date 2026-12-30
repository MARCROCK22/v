type Value = int | string

fn run(value Value) {
	x := if value is string && value.len == 3 { 1 } else { 0 }
	println(x)
}

fn main() {
	run(Value('abc'))
}
