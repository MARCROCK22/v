type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

type IdHolder = Holder[Id]

fn main() {
	h := IdHolder{
		value: 1
	}
	println(h.name())
}
