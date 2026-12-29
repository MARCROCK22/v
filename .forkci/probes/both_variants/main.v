import mid
import other
import value { Value, Real }

type Both = other.Value | value.Value
fn f(b Both) string { return match b { other.Value { 'other' } value.Value { 'value${b.n}' } } }

fn main() {
	other.touch()
	println('${f(Both(Value{}))} ${f(Value{})} ${f(Value{ n: 1 })}')
}
