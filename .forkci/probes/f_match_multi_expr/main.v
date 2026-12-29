import other
import value { Value }

type Sw = int | string | bool

fn main() {
	_ = other.touch()
	x := Sw('a')
	v := match x {
		int, string { Value{} }
		bool { Value{
			n: 1
		} }
	}
	println(v.n)
}
