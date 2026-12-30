struct Holder[T] {
	value T
}

fn (h Holder[T]) pair(u int) string {
	return '${h.value}|${u}'
}

type Id = int
type Ids = Holder[Id]

fn main() {
	i := Ids{Id(1)}
	f := i.pair
	println(f(2))
}
