interface Animal {
	name() string
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

fn main() {
	mut p := ?Animal(Animal(Dog{}))
	println(f(mut p))
	p = none
	println(f(mut p))
}

fn f(mut a ?Animal) string {
	h := fn [a] () string {
		v := a or { return 'none' }
		return v.name()
	}
	return h()
}
