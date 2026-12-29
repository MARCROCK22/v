import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	a := sizeof(Value)
b := sizeof(Value{})
d := sizeof([]Value)
e := __offsetof(Value, s)
println('${a}${b}${d}${e}')
}
