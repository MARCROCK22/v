fn first() int {
	struct Crate[T] {
		value T
	}

	return Crate[int]{
		value: 1
	}.value
}

fn second() string {
	struct Crate[T] {
		text []T
	}

	return Crate[string]{
		text: ['a']
	}.text[0]
}

fn main() {
	println(first())
	println(second())
}
