import other

type Id = int

fn (i Id) str() string {
	return 'main(${int(i)})'
}

fn main() {
	println(other.list_of(Id(1)))
	println(other.list_of(other.Id(2)))
	println(other.show_list(Id(1)))
	println(other.show_list(other.Id(2)))
}
