struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct Middle[T] {
	Host
	item T
}

fn (r Middle[T]) tagged[U](x U) string {
	return 'middle ${x} ${U.name}'
}

struct User {
	Middle[string]
}

fn run() {
	u := User{}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
