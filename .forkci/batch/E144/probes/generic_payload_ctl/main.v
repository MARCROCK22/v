struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

struct Fish {
	n string
}

interface Animal {
	n string
}

fn is_dog[T](a T) string {
	if true {
		if a is Dog {
			return 'dog ${a.n}'
		}
		return 'no dog'
	}
	return 'none'
}

fn main() {
	println(is_dog[Animal](Animal(Dog{'rex'})))
	println(is_dog[Animal](Animal(Cat{'tom', 3})))
}
