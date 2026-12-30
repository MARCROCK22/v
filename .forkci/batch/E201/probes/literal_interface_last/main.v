import value { Box }
import zzz

fn main() {
	b := Box[int]{
		v: 1
		n: value.Square{}
	}
	println(b.n.area())
	println(zzz.f())
	println(value.get().v)
}
