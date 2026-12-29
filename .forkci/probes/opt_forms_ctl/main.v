import mid
import other
import value { Value, Real }

struct O { mut: v ?Value = Value{} r ?Real = Real{} }

fn main() {
	other.touch()
	o := O{} x := ?Value(Value{}) v := o.v or { Value{ n: 1 } } r := o.r or { Real('x') } y := x or { Value{ n: 1 } } println('${v.n}${value.name(r)}${y.n}')
}
