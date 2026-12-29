import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn n(v Value) int { return v.n }

fn main() {
	other.touch()
	$for f in S.fields { println('${f.name}${n(Value{})}') }
}
