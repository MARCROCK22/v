import users

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	users.show(Id(4))
	println(users.own())
}
