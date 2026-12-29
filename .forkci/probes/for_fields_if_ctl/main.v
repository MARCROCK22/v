import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn main() {
	other.touch()
	$for f in S.fields { $if f.typ is int { println(Value{}.n) } $else { println(Value{}.n + 1) } }
}
