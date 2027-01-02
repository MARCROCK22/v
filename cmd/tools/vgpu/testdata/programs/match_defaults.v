fn na[T](v T) T {
	return v
}

struct S {
mut:
	a  int
	n  int    = na(5)
	nn int    = na[int](6)
	s  string = na('q')
}

fn main() {
	s := S{}
	println(s)
}
