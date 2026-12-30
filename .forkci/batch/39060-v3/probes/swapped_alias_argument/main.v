import lib

type Pair[A, B] = lib.Pair[B, A]

type Name = string

fn make() Pair[int, Name] {
	return Pair[int, Name]{}
}

fn main() {
	p := Pair[int, Name]{}
	println(p.names[bool]())
	println(make().names[bool]())
}
