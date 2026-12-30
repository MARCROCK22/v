struct Plain {}

fn (p Plain) kind[U]() string {
	return 'plain ${U.name}'
}

type Named = Plain

fn (n Named) kind[U]() string {
	return 'named ${U.name}'
}

fn main() {
	println(Named(Plain{}).kind[int]())
	println(Plain{}.kind[int]())
}
