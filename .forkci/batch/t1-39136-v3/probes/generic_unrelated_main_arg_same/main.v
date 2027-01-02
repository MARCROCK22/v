import ids

struct MainArg {
	k int
}

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	ids.show_with(MainArg{ k: 1 }, 7)
	println(Id(1))
}
