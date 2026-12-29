import mid
import other
import value { Value, Real }

struct Bx[T] { v T }
fn (b Bx[T]) get() T { return T{} }
fn (b Bx[T]) val() Value { return Value{} }

fn main() {
	other.touch()
	println('${Bx[Value]{}.get().n}${Bx[int]{}.val().n}${value.name(Bx[Real]{ v: Real{} }.get())}')
}
