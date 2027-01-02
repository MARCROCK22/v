import ids

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

fn main() {
	ids.show(Id('a'))
	ids.show(ids.Id(1))
	ids.show(3)
}
