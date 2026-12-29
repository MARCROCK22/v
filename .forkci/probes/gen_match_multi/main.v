import mid
import other
import value { Value, Real }

type Sw = int | string | bool
fn f[T](x Sw, t T) int { match x { int, string { v := Value{} return v.n } bool { return 0 } } }

fn main() {
	other.touch()
	println('${f(1, 1)}${f("a", 1)}${f(true, 1)}')
}
