import json
import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	v := json.decode(Value, '{"s":"q"}')! println('${v.n}${v.s}')
}
