struct Host {
	offset int
}

struct User {
	Host
}

type Alias = User

fn (r User) tagged(x int) string {
	return 'user ${x}'
}

fn (r Alias) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn main() {
	u := Alias(User{})
	f := u.tagged[int]
	println(f(5))
}
