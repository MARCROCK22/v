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
type Ids = Holder[Id]

fn main() {
	i := Ids{Id(1)}
	f := i.names[Id]
	println(f(Id(2)) == i.names[Id](Id(2)))
}
