import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	ids.show(Id(4))
	ids.show(ids.Id(1))
	ids.show(3)
}
