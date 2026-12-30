import time

struct S {
	t time.Time
}

fn same[T](a T, b T) {
	$for f in T.fields {
		println(a.$(f.name) == b.$(f.name))
	}
}

fn main() {
	a := time.unix(100)
	same(S{a}, S{a})
}
