import ids

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	ids.show(Id('hi'))
	ids.show(ids.Id(7))
}
