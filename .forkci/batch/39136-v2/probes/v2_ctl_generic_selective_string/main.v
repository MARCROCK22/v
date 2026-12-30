import users

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

fn main() {
	users.show(Id('a'))
	println(users.own())
}
