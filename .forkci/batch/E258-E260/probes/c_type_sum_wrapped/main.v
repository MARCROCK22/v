type Value = int | string

fn value() ?Value {
	return none
}

const x = value() or { 'text' }

fn main() {
	println(x as string)
}
