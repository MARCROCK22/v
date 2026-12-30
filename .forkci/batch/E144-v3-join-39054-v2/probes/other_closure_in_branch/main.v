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
	if a != none {
		if a is Cat {
			g := fn [a] () string {
				return a.n
			}
			println(g())
		}
	}
}
