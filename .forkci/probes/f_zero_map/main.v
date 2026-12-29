import other
import value { Value }

fn main() {
	_ = other.touch()
	m := $zero(map[string]Value)
	println(m['x'].n)
}
