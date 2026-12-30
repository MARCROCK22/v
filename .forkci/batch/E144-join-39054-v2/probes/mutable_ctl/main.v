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

fn rename(mut a Animal) {
	if true {
		if mut a is Dog {
			a.n = 'dog ${a.n}'
		}
	}
}

fn main() {
	mut a := Animal(Animal(Dog{'rex'}))
	rename(mut a)
	if true {
		println(a.n)
	}
	a = Animal(Cat{'tom', 3})
	if true {
		if mut a is Cat {
			a.birthday()
			a.age += 10
			println('${a.n} ${a.age}')
		}
	}
	if true {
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
