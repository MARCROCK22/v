struct Host {
	offset int
}

struct User {
	Host
}

type Alias = User

fn (r User) tagged[T](x T) string {
	return 'user ${x} ${T.name}'
}

fn (r Alias) tagged(x int) string {
	return 'alias ${x}'
}

fn main() {
	u := Alias(User{})
	f := u.tagged[int]
	println(f(5))
}
