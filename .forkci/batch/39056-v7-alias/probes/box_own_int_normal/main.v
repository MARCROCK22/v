struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct User[T] {
	Host
	item T
}

fn (r User[T]) tagged(x int) string {
	return 'own ${x}'
}

fn run() {
	u := User[string]{}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
