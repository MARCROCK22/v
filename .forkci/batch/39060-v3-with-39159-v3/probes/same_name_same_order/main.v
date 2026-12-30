import lib

type Pair[A, B] = lib.Pair[A, B]

fn make() Pair[int, string] {
	return Pair[int, string]{}
}

fn main() {
	p := make()
	println(p.names[bool]())
	println(make().names[bool]())
	println(p.with(true))
	println(make().with(true))
}
