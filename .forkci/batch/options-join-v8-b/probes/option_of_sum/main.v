fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

interface Animal {
	name() string
}

struct Dog {
	n int
}

fn (d Dog) name() string {
	return 'dog${d.n}'
}

type Val = int | string | Dog

struct Home {
	pet Animal
	v   Val
	all []Val
}

fn name_of[T](x T) string {
	return T.name
}

struct Boxed {
	v ?Val
}

fn run2(b Boxed) {
	if b.v != none {
		println(name_of(b.v))
		if b.v is int {
			println(name_of(b.v))
		}
	}
}

fn run(h Home) {
	run2(Boxed{
		v: h.v
	})
}

fn main() {
	run(Home{
		pet: Dog{1}
		v: 3
		all: [Val(4), 'a']
	})
}
