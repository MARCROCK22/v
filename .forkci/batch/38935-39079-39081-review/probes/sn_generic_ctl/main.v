import other

struct Box2[T] {
	s string
	v T
}

fn (b Box2[T]) str() string {
	return 'main box ${b.s} ${b.v}'
}

fn main() {
	println(Box2[int]{'x', 1})
	println('${other.box()}'.replace('\n', ' '))
	println(other.box().str().replace('\n', ' '))
}
