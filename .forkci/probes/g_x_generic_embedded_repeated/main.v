type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) own[T]() string {
	return T.name
}

fn (h Holder[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) both2[U, T](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) conv[U]() string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) zero[U]() U {
	return U{}
}

struct Emb {
	Holder[string]
}

struct GenEmb[V] {
	Holder[V]
}

fn top[A](_ A) {
	g := GenEmb[string]{Holder[string]{'q'}}
	println(g.own[string]())
	println(g.both[string, int](1))
}
fn main() {
	top(1.5)
	top('s')
}
