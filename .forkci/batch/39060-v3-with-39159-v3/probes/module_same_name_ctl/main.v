import boxes

struct Holder[T] {
	other T
}

type Boxed[T] = Holder[T]

fn make() Boxed[string] {
	return Boxed[string]{
		other: 'main'
	}
}

fn main() {
	println(boxes.make().value)
	println(make().other)
}
