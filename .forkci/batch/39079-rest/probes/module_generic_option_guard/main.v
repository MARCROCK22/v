import show

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	show.value(Id(1))
}
