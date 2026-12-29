import mid
import other
import value { Value, Real }

struct S {
	a int
	b string
}

fn main() {
	other.touch()
	$for f in S.fields {
r := Real{}
println('${f.name}${value.name(r)}') }
}
