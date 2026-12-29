import other
import value { Value }

type Sw = int | string | bool

fn f(x Sw) Value {
	match x {
		int, string { return Value{} }
		bool { return Value{
			n: 1
		} }
	}
}

fn main() {
	_ = other.touch()
	println(f(Sw('a')).n)
}
