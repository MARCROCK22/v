struct Cat {
	age int
}

struct Dog {
	name string
}

type Pet = Cat | Dog

fn age[T](mut p T) int {
	if p is Cat {
		c := p
		return c.age
	}
	return 0
}

fn main() {
	mut p := Pet(Cat{ age: 3 })
	println(age(mut p))
}
