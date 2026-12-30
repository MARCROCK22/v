import tools

struct User {
	id int
}

fn main() {
	t := tools.Tool{}
	println(t.many(1, 2))
	println(t.any(User{1}))
}
