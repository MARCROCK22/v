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
	a := ?Animal(Animal(Cat{'tom', 3}))
	f := fn [a] () string {
		if a != none {
			if a is Cat {
				return 'cat ${a.age}'
			}
		}
		return 'no cat'
	}
	println(f())
}
