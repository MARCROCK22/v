struct Box[T] {
	list []T
}

fn f[T](value T) {
	mut b := Box[T]{
		list: [value]
	}
	for mut item in b.list {
		item = value
	}
	println(b.list)
}

fn main() {
	f(1)
}
