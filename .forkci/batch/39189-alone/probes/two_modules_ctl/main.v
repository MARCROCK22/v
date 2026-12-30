import calc
import deep.calc as other

fn main() {
	a := spawn calc.inc(1)
	b := spawn other.inc(1)
	println(a.wait())
	println(b.wait())
}
