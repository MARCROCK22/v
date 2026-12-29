import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	println('${typeof[Value]().name} ${typeof(Value{}).name} ${typeof[Real]().name} ${typeof(Real{}).name} ${typeof[[]Value]().name}')
}
