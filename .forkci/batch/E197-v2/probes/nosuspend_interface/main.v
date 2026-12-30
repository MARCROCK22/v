interface Named {
	id int
}

struct User {
	id int
}

fn (n Named) num[T](x T) int {
	return int(x) + n.id
}

@[nosuspend]
fn total(n Named) int {
	return n.num[int](5)
}

fn main() {
	println(total(Named(User{2})))
}
