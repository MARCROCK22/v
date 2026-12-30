interface Named {
	name() string
}

struct User {}

fn (u User) name() string {
	return 'user'
}

type NamedAlias = Named

struct Outer {
	NamedAlias
}

fn main() {
	o := Outer{
		NamedAlias: User{}
	}
	println(o.name())
}
