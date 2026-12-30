import keys

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

fn main() {
	keys.show()
	println(Id('a'))
}
