import shapes

struct Host {
	offset int
}

struct User {
	Host
}

type Alias = User

fn (r User) tagged[T](x T) string {
	return 'main user ${x} ${T.name}'
}

fn (r Alias) tagged[T](x T) string {
	return 'main alias ${x} ${T.name}'
}

fn main() {
	shapes.run(Alias(User{}), 5)
	shapes.run(shapes.Alias(shapes.User{}), 5)
}
