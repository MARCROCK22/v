import a.ids

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

fn main() {
	ids.show()
	println(Id('a'))
}
