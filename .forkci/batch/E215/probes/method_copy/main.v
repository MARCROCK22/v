struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

struct Box[T] {
	pet T
}

fn (b Box[T]) age() int {
	p := b.pet
	if p is Cat {
		c := p
		return c.age
	}
	return 0
}

fn main() {
	println(Box[Pet]{ pet: Cat{ age: 3 } }.age())
	println(Box[Pet]{ pet: Dog{ name: 'rex' } }.age())
}
