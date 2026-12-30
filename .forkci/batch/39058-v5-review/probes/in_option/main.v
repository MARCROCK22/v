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
	f := fn (o ?Animal) string {
		if o == none {
			return 'none'
		}
		if x := o {
			return x.name()
		}
		return '-'
	}
	println(f(Animal(Cat{})))
	println(f(none))
}
