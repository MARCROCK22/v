struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

struct Shop {
	list []Boxed[string]
	keys map[string]Boxed[int]
}

fn main() {
	s := Shop{
		list: [Boxed[string]{}]
		keys: {
			'a': Boxed[int]{}
		}
	}
	println(s.list[0].kind[bool]())
	println(s.keys['a'].kind[bool]())
}
