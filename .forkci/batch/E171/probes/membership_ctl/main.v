const size = 2

struct Box[T] {
	value T
}

fn boxes(n int) [2]Box[string] {
	return [Box[string]{'a${n}'}, Box[string]{'b${n}'}]!
}

fn main() {
	a := boxes(1)
	n := 1
	println(Box[string]{'b${n}'} in a)
	println(Box[string]{'c${n}'} in a)
}
