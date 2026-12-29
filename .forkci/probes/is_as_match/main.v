import mid
import other
import value { Value, Real }

type Sw = int | Value

fn main() {
	other.touch()
	x := Sw(Value{})
a := if x is Value { x.n } else { 0 }
b := (x as Value).n
d := match x { Value { x.n } int { 0 } }
println('${a}${b}${d}')
}
