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
	e := Emb{Holder[string]{'q'}}
	g := GenEmb[string]{Holder[string]{'q'}}
	println(e.Holder.names[string, int](1))
	println(e.Holder.names[int](1))
	println(g.Holder.names[string, int](1))
}
fn main() {
	top(1.5)
	top('s')
}
