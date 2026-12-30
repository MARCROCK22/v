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

struct Zoo {
	list []?Animal
}

fn kind(z Zoo, i int) string {
	if z.list[i] != none {
		if z.list[i] is Dog {
			return 'dog'
		}
		return match z.list[i] {
			Cat { 'cat' }
			else { 'other' }
		}
	}
	return 'none'
}

fn main() {
	z := Zoo{
		list: [?Animal(Animal(Dog{'rex'})), ?Animal(Animal(Cat{'tom', 3})), ?Animal(Animal(Fish{'nemo'}))]
	}
	for i in 0 .. 3 {
		println(kind(z, i))
	}
}
