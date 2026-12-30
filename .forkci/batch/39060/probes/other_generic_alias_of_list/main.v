type List[T] = []T

fn (l List[T]) kind[U]() string {
	return '${T.name},${U.name},${l.len}'
}

fn main() {
	l := List[int]([1, 2])
	println(l.kind[f64]())
}
