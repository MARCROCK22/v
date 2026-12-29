import other
import value { Real }

type Sw = int | string | bool

fn main() {
	_ = other.touch()
	x := Sw(1)
	match x {
		int, string {
			v := Real{}
			println(v is int)
		}
		bool {}
	}
}
