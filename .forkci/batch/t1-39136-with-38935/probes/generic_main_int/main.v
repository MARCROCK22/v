import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	println(ids.text(Id(4)))
	ids.show(Id(4))
	println(ids.text(ids.Id(1)))
}
