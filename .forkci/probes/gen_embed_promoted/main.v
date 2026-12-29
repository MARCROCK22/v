import mid
import other
import value { Value, Real }

struct Base[T] { a T v Value = Value{} }
struct Emb[T] { Base[T] z int }

fn main() {
	other.touch()
	e := Emb[int]{ a: 1 } println('${e.a}${e.v.n}')
}
