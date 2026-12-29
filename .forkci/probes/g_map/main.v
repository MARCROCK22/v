import other
import value { Value }

fn f[T]() int {
	a := map[string]Value{}
	return a['x'].n
}

fn main() {
	_ = other.touch()
	println(f[int]())
}
