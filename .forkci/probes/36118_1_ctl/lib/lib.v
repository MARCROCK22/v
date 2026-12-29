module lib

pub struct Ban {
pub:
	reason string
}

pub interface Invoker {
	invoke() string
}

pub struct Bound[T] {
	proto T
}

fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub fn box[T](proto T) {
	i := Invoker(Bound[T]{
		proto: proto
	})
	println('${T.name}: ${i is Bound[T]}, ${i.invoke()}')
}
