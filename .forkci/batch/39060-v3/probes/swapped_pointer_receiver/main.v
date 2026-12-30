import lib

type Pair[A, B] = lib.Pair[B, A]

fn make() Pair[int, string] {
	return Pair[int, string]{
		a: 'x'
		b: 1
	}
}

fn main() {
	mut p := make()
	println(p.by_pointer[bool]())
	println(p.by_mut[u8](1))
	q := &p
	println(q.names[f32]())
}
