struct Limits {
mut:
	size  int
	sides []int
}

struct Base {
mut:
	limits Limits
}

struct Outer {
	Base
mut:
	n     int
	sides []int
}

struct Box[T] {
mut:
	value T
	sides []int
}

const limits = Limits{
	size:  1
	sides: [1, 2]
}
const outer = Outer{
	n:     1
	sides: [1, 2]
}
const box = Box[int]{
	value: 1
	sides: [1, 2]
}
const sides = [1, 2]
const names = {
	'a': 1
}
const size = int(1)
const literal = 1
const text = 'abc'
const state = &Limits{
	size: 1
}


fn main() {
	mut refs := []&Limits{}
	refs << &limits
	refs[0].size = 3
	println(limits.size)
}
