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

fn long_name(a Animal) bool {
	return true && a is Dog && a.n.len > 3
}

fn kind(a Animal) string {
	if true && a is Cat && a.age > 2 {
		return 'old cat ${a.n} ${a.age}'
	} else if true && a is Dog {
		return 'dog ${a.n}'
	}
	return 'other'
}

fn value(a Animal) string {
	return if true && a is Dog { a.n } else { 'no dog' }
}

fn main() {
	for a in [Animal(Dog{'rex'}), Animal(Dog{'hasso'}), Animal(Cat{'tom', 3}), Animal(Cat{'kit', 1})] {
		println('${long_name(a)} ${kind(a)}, ${value(a)}')
	}
}
