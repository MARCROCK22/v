interface Animal {
	n string
}

interface Swimmer {
	n string
	swim() string
}

struct Dog {
	n string
}

fn (d Dog) swim() string {
	return '${d.n} swims'
}

struct Cat {
	n string
}

fn find(ok bool) ?Animal {
	if ok {
		return Dog{'rex'}
	}
	return none
}

fn main() {
	a := find(true)
	if a != none {
		if a is Swimmer {
			println(a.swim())
		}
	}
	b := find(false)
	println(b == none)
}
