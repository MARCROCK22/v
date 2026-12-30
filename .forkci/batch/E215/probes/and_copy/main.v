struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn age[T](p T) int {
	if p is Cat && p.age > 1 {
		c := p
		return c.age
	}
	return 0
}

fn main() {
	println(age(Pet(Cat{ age: 3 })))
	println(age(Pet(Dog{ name: 'rex' })))
}
