import other
import value { Value }

type Sw = int | string | bool

fn main() {
	_ = other.touch()
	x := Sw(1)
	match x {
		int, string {
			v := []Value{len: 2}
			println(v[1].n)
		}
		bool {}
	}
}
