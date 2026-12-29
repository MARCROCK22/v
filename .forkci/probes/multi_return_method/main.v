struct Holder[T] {
	value T
}

fn (h Holder[T]) tup[U](u U) (T, U) {
	return h.value, u
}

fn pair() (int, f64) {
	return 4, 1.5
}

fn main() {
	a, b := Holder[int]{4}.tup(1.5)
	println('${a} ${b}')
	println(pair())
}
