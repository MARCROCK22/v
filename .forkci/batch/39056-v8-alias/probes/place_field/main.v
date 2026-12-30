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

fn (r Alias) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

struct Pair {
	u Alias
	v User
}

fn run[A](p Pair, a A) {
	f := p.u.tagged[A]
	g := p.v.tagged[A]
	println(f(a) + g(a))
}

fn main() {
	run(Pair{}, 5)
}
