const inc = add_mut

fn add_mut(mut l []int) {
	l << 7
}

struct Box[T] {
mut:
	seen []int
	v    T
}

fn (mut b Box[T]) set(v T) {
	b.v = v
	add_mut(mut b.seen)
}

fn main() {
	mut b := Box[string]{}
	b.set('a')
	b.set('b')
	println('${b.seen} ${b.v}')
}
