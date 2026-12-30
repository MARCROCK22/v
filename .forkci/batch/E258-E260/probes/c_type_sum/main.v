type Value = int | string

fn value() ?Value {
	return none
}

const x = value() or { Value('text') }

fn main() {
	println(x as string)
}
