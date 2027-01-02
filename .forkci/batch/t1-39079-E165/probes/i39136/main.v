import ids

type Id = string

fn (i Id) str() string {
	return 'main'
}

fn main() {
	ids.show()
	println(Id('a'))
}
