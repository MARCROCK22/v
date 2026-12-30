import lib

type Pair[A] = lib.Pair[int, A]

fn make() Pair[string] {
	return Pair[string]{}
}

fn main() {
	p := make()
	println(p.names[bool]())
	println(make().names[bool]())
}
