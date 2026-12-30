type Meters = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn top[A](_ A) string {
	h := Holder[string]{'q'}
	m := Holder[Meters]{Meters(1)}
	return h.names[string, Meters](Meters(1)) + ' ' + m.names[Meters, string]('s')
}

fn main() {
	println(top(1.5))
}
