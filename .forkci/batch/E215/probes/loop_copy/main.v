struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn age[T](p T) int {
	for p is Cat {
		c := p
		return c.age
	}
	return 0
}

fn main() {
	println(age(Pet(Cat{ age: 3 })))
	println(age(Pet(Dog{ name: 'rex' })))
}
