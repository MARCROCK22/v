import other
import value { Value }

type Sw = int | string | bool

fn main() {
	_ = other.touch()
	x := Sw('a')
	match x {
		int {}
		string {
			v := Value{}
			println(v.n)
		}
		bool {}
	}
}
