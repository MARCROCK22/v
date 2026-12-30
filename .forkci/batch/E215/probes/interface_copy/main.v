interface Named {
	name() string
}

struct Cat {
	age int
}

fn (c Cat) name() string {
	return 'cat'
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

fn age[T](p T) int {
	if p is Cat {
		c := p
		return c.age
	}
	return 0
}

fn main() {
	println(age(Named(Cat{ age: 3 })))
	println(age(Named(Dog{})))
}
