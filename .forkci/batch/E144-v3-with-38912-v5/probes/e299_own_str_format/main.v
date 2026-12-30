struct Dog {
	n string
}

struct Cat {
	n   string
	age int
}

interface Animal {
	n string
}

fn (d Dog) str() string {
	return 'dog ${d.n}'
}

fn has_name(a Animal) bool {
	if a is Dog {
		text := '${a:s}'
		return text.contains('rex')
	}
	return false
}

fn main() {
	println(has_name(Animal(Dog{'rex'})))
	println(has_name(Animal(Cat{'tom', 3})))
}
