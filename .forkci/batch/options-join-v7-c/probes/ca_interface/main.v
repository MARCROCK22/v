interface Animal {
	name() string
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

fn main() {
	f := fn (mut a ?Animal) string {
		h := fn [a] () string {
			v := a or { return 'none' }
			return v.name()
		}
		return h()
	}
	mut p := ?Animal(Animal(Dog{}))
	println(f(mut p))
	p = none
	println(f(mut p))
}
