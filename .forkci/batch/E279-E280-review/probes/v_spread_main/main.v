struct Box[T] {
	value T
}

fn count(b ...Box[int]) int {
	return b.len
}

fn pass(b ...Box[int]) int {
	return count(...b)
}

fn main() {
	println(pass())
}
