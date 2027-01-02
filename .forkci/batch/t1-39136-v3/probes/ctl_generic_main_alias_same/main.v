import ids

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	ids.show(Id(1))
	ids.show(ids.Id(7))
}
