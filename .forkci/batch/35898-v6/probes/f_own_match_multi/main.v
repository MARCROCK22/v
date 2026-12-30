import other

struct Value {
	n int = 5
}

type Sw = int | string | bool

fn main() {
	_ = other.touch()
	x := Sw('a')
	match x {
		int, string {
			v := Value{}
			println(v.n)
		}
		bool {}
	}
}
