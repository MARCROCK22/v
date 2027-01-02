import other

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	println(other.list_of(Id('a')))
	println(other.list_of(other.Id(2)))
	println(other.show_list(Id('a')))
	println(other.show_list(other.Id(2)))
}
