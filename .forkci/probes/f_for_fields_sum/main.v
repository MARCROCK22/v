import other
import value { Real }

struct S {
	a int
	b string
}

fn main() {
	_ = other.touch()
	$for f in S.fields {
		v := Real{}
		println('${f.name}${v is int}')
	}
}
