import mid
import other
import value { Value, Real }

enum E { x y }

fn main() {
	other.touch()
	$for e in E.values { v := Value{} println('${e.name}${v.n}') }
}
