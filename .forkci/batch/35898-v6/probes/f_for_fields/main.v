import other
import value { Value }

struct S {
	a int
	b string
}

fn main() {
	_ = other.touch()
	$for f in S.fields {
		v := Value{}
		println('${f.name}${v.n}')
	}
}
