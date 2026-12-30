interface Named {
	name() string
}

struct User {}

fn (u User) name() string {
	return 'user'
}

struct Outer {
	Named
}

fn main() {
	o := Outer{
		Named: User{}
	}
	println(o.name())
}
