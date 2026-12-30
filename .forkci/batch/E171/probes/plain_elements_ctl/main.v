const size = 2

struct Box[T] {
	value T
}

struct Thing {
	n int
}

fn main() {
	a := [2]Thing{init: Thing{index}}
	println(a[1].n)
	b := [2]&Box[int]{init: &Box[int]{index}}
	println(b[1].value)
	c := [2]int{init: index}
	println(c[1])
}
