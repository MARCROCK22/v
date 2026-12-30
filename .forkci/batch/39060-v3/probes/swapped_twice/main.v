import mid

type Pair[A, B] = mid.Pair[B, A]

fn make() Pair[int, string] {
	return Pair[int, string]{}
}

fn main() {
	p := make()
	println(p.names[bool]())
	println(make().names[bool]())
}
