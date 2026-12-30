struct Cat {
	age int
}

fn age[T](p ?T) int {
	if p != none {
		c := p
		return c.age
	}
	return 0
}

fn main() {
	println(age(?Cat(Cat{ age: 3 })))
	println(age[Cat](none))
}
