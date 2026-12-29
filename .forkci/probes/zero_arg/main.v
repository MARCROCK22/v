import mid
import other
import value { Value, Real }

fn f[T]() T { return $zero(T) }

fn main() {
	other.touch()
	println('${f[Value]().n}${value.name(f[Real]())}')
}
