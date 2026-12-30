import lib

type Pair[A, B] = lib.Pair[B, A]

fn make() Pair[int, string] {
	return Pair[int, string]{
		a: 'x'
		b: 1
	}
}

fn main() {
	p := make()
	println(p.first[bool]())
	println(make().first[bool]())
}
