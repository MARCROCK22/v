const size = 2

struct Box[T] {
	value T
}

struct Thing {
	n int
}

fn main() {
	a := [size]Thing{init: Thing{index}}
	println(a[1].n)
	b := [size]&Box[int]{init: &Box[int]{index}}
	println(b[1].value)
	c := [size]int{init: index}
	println(c[1])
}
