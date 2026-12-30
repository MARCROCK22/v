struct Host {
	offset int
}

struct User {
	Host
}

type Alias = User

fn (r Host) tagged[T](x T) string {
	return 'host ${x} ${T.name}'
}

fn (r User) tagged(x int) string {
	return 'user ${x}'
}

fn main() {
	u := Alias(User{})
	f := u.tagged[int]
	println(f(5))
}
