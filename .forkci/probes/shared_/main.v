import mid
import other
import value { Value, Real }

struct Sh { mut: v Value }

fn main() {
	other.touch()
	shared s := Sh{ v: Value{} } lock s { s.v = Value{} } n := rlock s { s.v.n } println(n)
}
