module shapes

pub struct Shape {
pub:
	n int
}

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) names[U](_ U) string {
	return 'shapes box ${sizeof(T)} ${sizeof(U)}'
}

pub fn (b Box[T]) echo[U](u U) U {
	return u
}

pub fn (b Box[T]) many[U](u U) []U {
	return [u]
}

pub fn (b Box[T]) table[U](u U) map[string]U {
	return {
		'k': u
	}
}

pub fn names[U](_ U) string {
	return 'shapes fn ${sizeof(U)}'
}

// The receiver is a type of the caller, which can have the name of one of this module.
pub fn on_open[X](x X) string {
	f := x.names[int]
	return f(1)
}

pub fn call_open[X](x X) string {
	return x.names[int](1)
}

pub fn on_box[A](a A) string {
	b := Box[A]{a}
	f := b.names[A]
	g := names[A]
	return '${f(a)} ${g(a)}'
}

pub fn passes[A](a A) A {
	b := Box[int]{1}
	f := b.echo[A]
	g := b.many[A]
	h := b.table[A]
	return if g(a).len == 1 && h(a).len == 1 { f(a) } else { a }
}
