import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn main() {
	other.touch()
	$for f in S.fields { l := []Value{len: 2} println('${f.name}${l[1].n}') }
}
