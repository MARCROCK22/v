fn wrap[T](x T) []T {
	return [x, x]
}

struct Box[T] {
	v T
}

fn (b Box[T]) shown() string {
	return wrap(b.v)[..1].str() + wrap(b.v)[0].str()
}

fn main() {
	println(Box[int]{1}.shown())
	println(Box[string]{'a'}.shown())
}
