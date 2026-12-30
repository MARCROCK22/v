struct W[T] {
	n   int
	arr []T
}

fn (w W[T]) of[U](value U) int {
	return w.n * int(value)
}

fn (w W[T]) name[U](_ U) string {
	return U.name
}

fn (w W[T]) big() []T {
	return w.arr.filter(|x| w.of(x) > 1)
}

fn (w W[T]) down() []T {
	return w.arr.sorted(|x, y| w.of(y) < w.of(x))
}

fn some[T](w W[T], values []T) bool {
	return values.any(|x| w.of(x) == 3)
}

fn names[T](w W[T], want string) int {
	return w.arr.count(|x| w.name(x) == want)
}

fn nested[T](w W[T]) int {
	return w.arr.filter(|x| w.arr.any(|y| w.of(y) > w.of(x))).len
}

fn main() {
	i := W[int]{1, [1, 3, 2]}
	f := W[f64]{2, [1.0, 0.5]}
	println('1 ' + i.big().str())
	println('2 ' + f.big().str())
	println('3 ' + i.down().str())
	println('4 ' + f.down().str())
	println('5 ' + some(i, [1, 3]).str())
	println('6 ' + some(f, [1.5]).str())
	println('7 ' + names(i, 'int').str())
	println('8 ' + names(f, 'f64').str())
	println('9 ' + nested(i).str())
}
