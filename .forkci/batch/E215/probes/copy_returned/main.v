struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn own[T](c T) int {
	return c.age
}

fn age[T](p T) int {
	if p is Cat {
		c := p
		return own(c)
	}
	return 0
}

fn main() {
	println(age(Pet(Cat{ age: 3 })))
	println(age(Pet(Dog{ name: 'rex' })))
}
