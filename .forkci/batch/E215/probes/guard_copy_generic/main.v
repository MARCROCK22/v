struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn name[T](p T) string {
	if p !is Cat {
		return 'none'
	}
	mut c := p
	c = Dog{ name: 'a' }
	return if c is Dog { 'Dog' } else { 'Cat' }
}

fn main() {
	println(name(Pet(Cat{ age: 3 })))
	println(name(Pet(Dog{ name: 'rex' })))
}
