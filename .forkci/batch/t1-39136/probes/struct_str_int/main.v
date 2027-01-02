import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	ids.show()
	println(ids.box())
	println(Id(4))
}
