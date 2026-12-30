import other
import value { Value }

fn main() {
	other.touch()
	a := []Value{len: 2, init: Value{}}
	b := if a.len == 2 { Value(1) } else { Value('x') }
	println('${value.name(Value{})} ${value.name(a[1])} ${if b is int { 'vint' } else { 'vstring' }}')
}
