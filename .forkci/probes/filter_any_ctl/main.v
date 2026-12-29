import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	a := [Value{}, Value{ n: 1 }] println('${a.filter(it == Value{}).len}${a.any(it != Value{})}${a.all(it == Value{})}')
}
