import other
import value { Value }

type Sw = int | string | bool

fn f[T]() int {
	x := Sw('a')
	match x {
		int, string {
			v := Value{}
			return v.n
		}
		bool {}
	}
	return 0
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
