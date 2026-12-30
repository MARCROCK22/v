struct Host {
	n int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${x}'
}

struct User[T] {
	Host
	value T
}

fn (u User[T]) tagged(x int) string {
	return 'own ${x}'
}

fn run[A](a A) {
	u := User[A]{
		value: a
	}
	println(u.tagged(1))
	println(a)
}

fn main() {
	run(1.5)
}
