type Id = int
type Number = int
type Score = Number
type Numbers = []int
type Ids = []Id
type Table = map[string]Id

struct Box[T] {
	item T
}

type IntBox = Box[int]
type IdBox = Box[Id]
type IdBox2 = IdBox

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) opt() ?T {
	return h.value
}

fn (h Holder[T]) res() !T {
	return h.value
}

fn (h &Holder[T]) ref() &T {
	return &h.value
}

fn (h Holder[T]) dict() map[string]T {
	mut m := map[string]T{}
	m['a'] = h.value
	return m
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

fn ref_box[U](_ &Box[U]) string {
	return U.name
}

fn boxes[U](_ []Box[U]) string {
	return U.name
}

fn option_box[U](_ ?Box[U]) string {
	return U.name
}

fn map_box[U](_ map[string]Box[U]) string {
	return U.name
}

fn many_boxes[U](x ...Box[U]) string {
	return '${U.name} ${x.len}'
}

fn box[U](_ Box[U]) string {
	return U.name
}

fn main() {
	h := Holder[IntBox]{Box[int]{1}}
	println(box(h.get()))
	println(ref_box(h.ref()))
	println(boxes(h.all()))
	println(option_box(h.opt()))
	println(map_box(h.dict()))
	println(many_boxes(h.get(), h.value))
	println(name(h.get()))
	println(name(h.get().item))
	println(name(h.value.item))
}
