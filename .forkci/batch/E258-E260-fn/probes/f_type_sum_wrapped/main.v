type Value = int | string

fn value() ?Value {
	return none
}

fn main() {
	x := value() or { 'text' }
	println(x as string)
}
