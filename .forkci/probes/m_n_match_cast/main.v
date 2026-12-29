import other
import value { Real }
fn main() {
	k := other.touch().len
	b := match k { 0 { Real('x') } else { Real(1) } }
	if b is int { println('ok') }
}
