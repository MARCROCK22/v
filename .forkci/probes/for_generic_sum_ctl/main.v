import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn g[T](t T) { $for f in T.fields { r := Real{} println('${f.name}${value.name(r)}') } }

fn main() {
	other.touch()
	g(S{})
}
