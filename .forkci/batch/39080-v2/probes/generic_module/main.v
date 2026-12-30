import util

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	util.same(Id(1), Id(1))
	util.same(Id(1), Id(2))
}
