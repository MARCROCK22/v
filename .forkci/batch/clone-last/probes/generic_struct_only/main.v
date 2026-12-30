fn list() []string {
	return ['a', 'b']
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[int]{1}.v)
	println(list().clone().last())
}
