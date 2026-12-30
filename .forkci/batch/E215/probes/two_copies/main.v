struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn age[T](p T) int {
	if p is Cat {
		b := p
		c := b
		return c.age
	}
	return 0
}

fn main() {
	println(age(Pet(Cat{ age: 3 })))
	println(age(Pet(Dog{ name: 'rex' })))
}
