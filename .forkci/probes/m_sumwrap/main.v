import other
import value { Value }

type Sw = int | Value

fn main() {
	other.touch()
	x := Sw(Value{})
	if x is Value {
		println(x.n)
	}
}
