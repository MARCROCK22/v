struct Holder[T] {
	value T
}

type IntHolder = Holder[int]

fn count[T](list []Holder[T]) string {
	return '${T.name} ${list.len}'
}

fn main() {
	println(count([Holder[int]{}]))
}
