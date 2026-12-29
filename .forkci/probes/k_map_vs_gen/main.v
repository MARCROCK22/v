import other
import value { Value }

fn main() {
	other.touch()
	mut a := Value{} a['x'] = 1
c := []Value{len: 2}
d := $zero(Value)
println('${a.len}${c[1].len}${d.len}')
}
