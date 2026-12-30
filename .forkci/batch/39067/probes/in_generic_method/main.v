struct Box[T] {
	v T
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn (b Box[T]) name() string {
	return T.name
}

fn (b Box[T]) get() T {
	return b.v
}

fn (b Box[T]) kind[U](u U) string {
	return '${T.name},${U.name},${u}'
}

struct Maker {}

fn (m Maker) box[T](x T) string {
	return Box{
		v: x
	}.name()
}

fn main() {
	println(Maker{}.box(1))
	println(Maker{}.box('a'))
}
