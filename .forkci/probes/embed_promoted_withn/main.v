import mid
import other
import value { Value, Real }

struct Base { a int v Value = Value{ n: 2 } }
struct Emb { Base z int }

fn main() {
	other.touch()
	e := Emb{ a: 1 } println('${e.a}${e.v.n}')
}
