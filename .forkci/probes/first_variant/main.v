import mid
import other
import value { Value, Real }

type Sv = Value | int
fn f(s Sv) int { return if s is Value { s.n } else { 0 } }

fn main() {
	other.touch()
	println('${f(Sv{})}${f($zero(Sv))}')
}
