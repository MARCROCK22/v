import lib

struct B {
	n int
}

type Val = B | string

fn main() {
	println(lib.same(Val(B{1}), Val(B{1})))
	println(lib.same(Val(B{1}), Val(B{2})))
}
