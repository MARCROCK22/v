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

type Texts = Holder[string]
type More = Texts

fn main() {
	t := Texts(Holder[string]{})
	println(t.kind[int]())
	println(More(t).kind[bool]())
}
