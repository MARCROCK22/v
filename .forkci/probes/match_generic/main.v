import mid
import other
import value { Value, Real }

fn f[T](t T) int { $if T is int { v := Value{} return v.n } $else { return Value{}.n + 1 } }

fn main() {
	other.touch()
	println('${f(1)}${f("a")}')
}
