interface Animal {
	name() string
}

struct Cat {}

fn (c Cat) name() string {
	return 'cat'
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

fn main() {
	println(f(Animal(Cat{})))
	println(f(Animal(Dog{})))
}

fn f(v Animal) string {
	if v !is Cat {
		return '-'
	}
	l := [v, Animal(Dog{})]
	return l[0].name() + l[1].name()
}
