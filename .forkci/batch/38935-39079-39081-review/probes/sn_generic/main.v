import other

struct Box[T] {
	s string
	v T
}

fn (b Box[T]) str() string {
	return 'main box ${b.s} ${b.v}'
}

fn main() {
	println(Box[int]{'x', 1})
	println('${other.box()}'.replace('\n', ' '))
	println(other.box().str().replace('\n', ' '))
}
