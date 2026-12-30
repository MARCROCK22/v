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

fn main() {
	list := [?Animal(Animal(Dog{'rex'})), ?Animal(Animal(Cat{'tom', 3})), ?Animal(Animal(Fish{'nemo'}))]
	mut dogs := 0
	mut ages := 0
	for a in list {
		if a != none {
			if a is Dog {
				dogs++
				continue
			}
			match a {
				Cat { ages += a.age }
				else { println('other ${a.n}') }
			}
		}
	}
	println('${dogs} ${ages}')
	names := list.map(fn (a ?Animal) string {
		if a != none && a is Cat {
			return '${a.n} ${a.age}'
		}
		return '-'
	})
	println(names)
}
