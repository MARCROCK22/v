import mid
import other
import value { Value, Real }

type Sw = int | string | bool
fn f(x Sw) int { match x { int, string { v := Value{} return v.n } bool { return 0 } } }

fn main() {
	other.touch()
	println('${f(1)}${f("a")}${f(true)}')
}
