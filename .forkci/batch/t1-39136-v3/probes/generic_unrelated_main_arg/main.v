import ids

struct MainArg {
	k int
}

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	ids.show_with(MainArg{ k: 1 }, 7)
	println(Id('a'))
}
