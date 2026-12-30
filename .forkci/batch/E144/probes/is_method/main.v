interface Animal {
	name() string
}

struct Base {
	id int
}

struct Dog {
	Base
	n string
mut:
	barks int
}

fn (d Dog) name() string {
	return d.n
}

fn (d &Dog) bark() string {
	return '${d.n}: wau ${d.id}'
}

struct Cat {
	n string
}

fn (c &Cat) name() string {
	return c.n
}

fn (c Cat) meow(times int) string {
	return '${c.n}: ' + 'miau'.repeat(times)
}

fn sound(a ?Animal) string {
	if a != none {
		if a is Dog {
			return a.bark() + ' ' + a.name()
		}
		if a is Cat {
			return a.meow(2) + ' ' + a.name()
		}
	}
	return 'none'
}

fn main() {
	println(sound(Animal(Dog{ Base: Base{7}, n: 'rex' })))
	println(sound(Animal(Cat{'tom'})))
	println(sound(Animal(&Cat{'kit'})))
	println(sound(none))
}
