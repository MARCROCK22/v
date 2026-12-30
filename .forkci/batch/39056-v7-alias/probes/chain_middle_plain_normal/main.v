struct Host {
	offset int
}

struct User {
	Host
}

type One = User
type Two = One

fn (r User) tagged[T](x T) string {
	return 'user ${x} ${T.name}'
}

fn (r One) tagged(x int) string {
	return 'one ${x}'
}

fn main() {
	u := Two(One(User{}))
	f := u.tagged[int]
	println(f(5))
}
