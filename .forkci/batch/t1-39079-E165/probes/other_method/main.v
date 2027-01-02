import show

type Id = int

fn (i Id) half() int {
	return int(i) / 2
}

fn (i Id) label(prefix string) string {
	return prefix + int(i).str()
}

fn main() {
	println(show.half(Id(8)))
	println(show.label(Id(9)))
}
