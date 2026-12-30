interface Animal {
	n string
}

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

fn next(mut a ?Animal) string {
	if a != none {
		if mut a is Dog {
			return 'dog ${a.n}'
		}
	}
	a = Animal(Dog{'new'})
	if a != none {
		if mut a is Dog {
			return 'now ${a.n}'
		}
	}
	return 'none'
}

fn main() {
	mut x := ?Animal(Animal(Cat{'tom', 3}))
	println(next(mut x))
	println(next(mut x))
}
