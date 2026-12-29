import other
import value { Real }

struct Gs[T] {
	t T
	r Real = Real{}
}

fn holds_int(r Real) bool {
	return r is int
}

fn main() {
	other.touch()
	if holds_int(Gs[string]{}.r) {
		println('ok')
	}
}
