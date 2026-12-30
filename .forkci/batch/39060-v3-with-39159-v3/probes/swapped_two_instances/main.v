import lib

type Pair[A, B] = lib.Pair[B, A]

fn main() {
	a := Pair[int, string]{}
	b := Pair[string, int]{}
	c := lib.Pair[int, string]{}
	println(a.names[bool]())
	println(b.names[bool]())
	println(c.names[bool]())
}
