import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn main() {
	other.touch()
	println(mid.fields(S{}))
}
