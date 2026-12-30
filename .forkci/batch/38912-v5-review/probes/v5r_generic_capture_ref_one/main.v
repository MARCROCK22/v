struct Item {
	n int
}

fn run[T](first T, other T) []T {
	mut x := unsafe { first }
	f := fn [mut x, other] [T]() []T {
		old := x
		n := 1
		x = unsafe { other }
		return if n == 1 { [old, x] } else { []T{} }
	}
	return f()
}

fn main() {
	a := &Item{1}
	b := &Item{2}
	println(run[&Item](a, b).map(it.n))
}
