import other
import value { Value }

struct A {}

struct B {}

fn (a A) go() {}

fn (b B) go() {}

interface Go {
	go()
}

fn main() {
	_ = other.touch()
	x := Go(A{})
	match x {
		A, B {
			v := Value{}
			println(v.n)
		}
		else {}
	}
}
