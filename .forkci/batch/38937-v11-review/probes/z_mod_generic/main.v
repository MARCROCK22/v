import m

struct Pair[T] {
	z T
}

fn main() {
	mut b := m.Box{}
	println(b.v[1].n)
	println(Pair[int]{
		z: 6
	}.z)
}
