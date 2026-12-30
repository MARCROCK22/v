struct Holder[T] {
	value T
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Id = int
type Names = Holder[string]

fn main() {
	n := Names{'q'}
	p := &n
	f := p.names[int]
	println(f(1))
}
