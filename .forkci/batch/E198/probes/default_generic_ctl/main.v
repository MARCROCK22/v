struct Box[T] {
	value T
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
}

fn main() {
	b := Box[string]{
		value: 'a'
	}
	println(b.value)
	println(b.same[1])
	println(b.count[2])
}
