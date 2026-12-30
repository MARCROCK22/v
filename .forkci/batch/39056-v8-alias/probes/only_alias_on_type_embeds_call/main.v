struct Host {
	offset int
}

struct User {
	Host
}

type Alias = User

fn (r Alias) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn (r Host) tagged[T](x T) string {
	return 'host ${x} ${T.name}'
}

fn run[A](a A) {
	u := User{}
	println(u.tagged[A](a))
}

fn main() {
	run(5)
}
