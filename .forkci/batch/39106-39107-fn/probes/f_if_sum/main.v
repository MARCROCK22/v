fn yes() bool {
	return true
}

type Value = int | string



fn main() {
	x := if yes() { Value(1) } else { Value('a') }
	println(x is int)
}
