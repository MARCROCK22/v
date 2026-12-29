import mid
import other
import value { Value, Real }

@[one]
@[two]
struct A {}

fn main() {
	other.touch()
	$for a in A.attributes { v := Value{} println('${a.name}${v.n}') }
}
