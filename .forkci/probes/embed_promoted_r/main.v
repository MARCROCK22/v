import mid
import other
import value { Value, Real }

struct Base {
a int
r Real = Real{}
}
struct Emb {
Base
z int
}

fn main() {
	other.touch()
	e := Emb{ a: 1 }
println('${e.a}${value.name(e.r)}')
}
