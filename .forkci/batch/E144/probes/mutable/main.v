interface Animal {
mut:
	n string
}

struct Dog {
mut:
	n string
}

struct Cat {
mut:
	n   string
	age int
}

fn (mut c Cat) birthday() {
	c.age++
}

fn rename(mut a ?Animal) {
	if a != none {
		if mut a is Dog {
			a.n = 'dog ${a.n}'
		}
	}
}

fn main() {
	mut a := ?Animal(Animal(Dog{'rex'}))
	rename(mut a)
	if a != none {
		println(a.n)
	}
	a = Animal(Cat{'tom', 3})
	if a != none {
		if mut a is Cat {
			a.birthday()
			a.age += 10
			println('${a.n} ${a.age}')
		}
	}
	if a != none {
		match mut a {
			Cat {
				a.birthday()
				println(a.age)
			}
			else {
				println('other')
			}
		}
	}
}
