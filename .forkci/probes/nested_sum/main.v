import mid
import other
import value { Value, Real }

type Outer = Real | bool

fn main() {
	other.touch()
	o := Outer(Real{}) a := match o { Real { value.name(o) } bool { 'bool' } } b := value.name(o as Real) println('${a}${b}')
}
