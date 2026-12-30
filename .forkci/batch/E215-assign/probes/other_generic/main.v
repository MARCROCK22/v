struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn age[T](p T) int {
	if p is Cat {
		mut c := p
		c = Dog{ name: 'rex' }
		return 1
	}
	return 0
}

fn main() {
	println(age(Pet(Cat{ age: 3 })))
}
