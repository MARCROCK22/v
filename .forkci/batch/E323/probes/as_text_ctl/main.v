struct Crate[T] {
	value T
}

fn main() {
	c := Crate[int]{
		value: 5
	}
	println('${c}'.contains('value: 5'))
}
