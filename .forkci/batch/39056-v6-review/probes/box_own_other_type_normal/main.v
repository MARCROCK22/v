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

fn (u User[T]) tagged(x T) string {
	return 'own ${x} ${T.name}'
}

fn run() {
	u := User[string]{}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
