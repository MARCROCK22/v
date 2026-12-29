import mid
import other
import value { Value, Real }

type Sw = int | string | bool

fn main() {
	other.touch()
	x := Sw('a') v := match x { int, string { Value{} } bool { Value{ n: 1 } } } println(v.n)
}
