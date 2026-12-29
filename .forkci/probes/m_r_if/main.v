import other
import value { Real }
fn main() {
	k := other.touch().len
	a := if k > 0 { Real{} } else { Real('x') }
	mut c := Real('x')
	c = Real{}
	if a is int && c is int { println('ok') }
}
