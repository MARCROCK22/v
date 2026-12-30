type Number = int
type Score = Number
type Meters = f64
type Area = f64

fn (a Score) * (b Score) Number {
	return Number(int(a) * int(b))
}

fn (a Meters) * (b Meters) Area {
	return Area(f64(a) * f64(b))
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

fn generic[T](h Holder[T]) {
	println('generic ' + h.names(h.value * h.value))
	println('generic callback ' + h.all().map(h.names(it * it))[0])
}

fn main() {
	s := Holder[Score]{2}
	m := Holder[Meters]{2.0}
	println('plain ' + s.names(s.value * s.value))
	println('plain ' + m.names(m.value * m.value))
	println('callback ' + s.all().map(s.names(it * it))[0])
	println('callback ' + m.all().map(m.names(it * it))[0])
	generic(s)
	generic(m)
}
