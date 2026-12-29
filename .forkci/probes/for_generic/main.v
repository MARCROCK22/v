import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn g[T](t T) {
$for f in T.fields {
v := Value{}
println('${f.name}${v.n}') } }

fn main() {
	other.touch()
	g(S{})
}
