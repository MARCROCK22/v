const size = 2

struct Box[T] {
	value T
}

struct Pair[A, B] {
	first  A
	second B
}

fn main() {
	a := [size]Pair[int, string]{init: Pair[int, string]{
		first:  index
		second: 'b'
	}}
	println('${a[1].first} ${a[1].second}')
}
