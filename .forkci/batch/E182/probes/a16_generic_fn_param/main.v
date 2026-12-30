type Id = int
type Ids = []Id
type IdMap = map[string]Id
type Ints = []int
type IdFn = fn (Id) string
type Three = [3]Id

struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

type IdHolder = Holder[Id]

fn held[T](h Holder[T]) string {
	return T.name
}

fn held_ref[T](h &Holder[T]) string {
	return T.name
}

fn held_all[T](h []Holder[T]) string {
	return T.name
}

fn elem[T](a []T) string {
	return T.name
}

fn val[T](m map[string]T) string {
	return T.name
}

fn arg[T](f fn (T) string) string {
	return T.name
}

fn whole[T](a T) string {
	return T.name
}

fn show_id(i Id) string {
	return '${i}'
}

fn main() {
	h := IdHolder{
		value: 1
	}
	println(held(h))
	println(held_ref(&h))
	println(elem(Ids([Id(1)])))
	println(elem(Ints([1])))
	println(elem([Id(1)]))
	println(val(IdMap({
		'a': Id(1)
	})))
	println(whole(h))
	println(whole(Ids([Id(1)])))
}
