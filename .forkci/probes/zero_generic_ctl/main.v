import mid
import other
import value { Value, Real }

fn f[T]() int { v := $zero(Value) return v.n }

fn main() {
	other.touch()
	println(f[int]())
}
