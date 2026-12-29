import other
import value { Real }

struct Gs[T] {
	t T
	r Real
}

fn main() {
	other.touch()
	a := Gs[int]{
		r: Real(1)
	}
	if a.r is int {
		println('ok')
	}
}
