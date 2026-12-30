interface Named {
	name string
}

struct User {
	name string
}

struct Receiver {
	n int = 7
}

fn (r Receiver) join[T Named](list ...T) string {
	return list.map(it.name).join(',')
}

fn main() {
	r := Receiver{}
	println(r.join(User{'a'}, User{'b'}))
	u := &User{'c'}
	println(r.join(*u))
}
