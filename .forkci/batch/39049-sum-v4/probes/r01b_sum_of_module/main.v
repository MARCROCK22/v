import lib

struct B {
	n int
}

type Val = B | string

fn main() {
	v := Val(B{3})
	println(v is B)
	println(lib.same(lib.Val(lib.A{1}), lib.Val(lib.A{2})))
	println(lib.same(lib.Val(lib.A{1}), lib.Val('a')))
}
