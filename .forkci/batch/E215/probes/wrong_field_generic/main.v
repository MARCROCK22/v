struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn name[T](p T) string {
	if p is Cat {
		c := p
		return c.name
	}
	return ''
}

fn main() {
	println(name(Pet(Cat{ age: 3 })))
}
