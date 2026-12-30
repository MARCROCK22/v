interface Animal {
	n string
}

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

fn find(n int) !Animal {
	return match n {
		0 { Animal(Dog{'rex'}) }
		1 { Animal(Cat{'tom', 3}) }
		else { error('no animal ${n}') }
	}
}

fn kind(n int) !string {
	match find(n)! {
		Dog { return 'dog' }
		Cat { return 'cat' }
		else { return 'other' }
	}
}

fn main() {
	println(kind(0)!)
	println(kind(1)!)
	println(kind(2) or { err.msg() })
	if a := find(1) {
		if a is Cat {
			println(a.age)
		}
	}
	println((find(0)! as Dog).n)
	b := find(5) or { Animal(Fish{'nemo'}) }
	println(b is Fish)
}
