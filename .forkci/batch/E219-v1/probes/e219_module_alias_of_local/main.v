import shapes

struct User {
	id int
}

struct Mine {
	shapes.Boxed[User]
}

fn main() {
	mut m := Mine{}
	m.set(User{
		id: 4
	})
	println(m.get().id)
}
