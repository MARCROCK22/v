import users

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	users.show()
	println(Id(4))
}
