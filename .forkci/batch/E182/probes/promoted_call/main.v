struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}:${T.name}'
}

fn (h Host) kind[T]() string {
	return '${h.offset}/${T.name}'
}

fn (h Host) plain(x int) string {
	return '${h.offset}-${x}'
}

struct User {
	Host
	name string
}

type Any = User | int

fn run(x Any, a int) {
	if x is User {
		println(x.tagged[int](a))
	}
}

fn main() {
	run(User{
		Host: Host{2}
	}, 5)
}
