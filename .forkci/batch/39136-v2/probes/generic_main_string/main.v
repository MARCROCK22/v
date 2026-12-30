import ids

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

fn main() {
	println(ids.text(Id('a')))
	ids.show(Id('a'))
	println(ids.text(ids.Id(1)))
}
