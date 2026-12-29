import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn main() {
	other.touch()
	$for f in S.fields { v := Value{ n: 1 } println('${f.name}${v.n}') }
}
