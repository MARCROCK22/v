type Value = int | string

fn value() ?Value {
	return none
}

fn main() {
	x := value() or { Value('text') }
	println(x as string)
}
