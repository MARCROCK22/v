import show

type Id = int

fn (i Id) name() string {
	return 'id ' + int(i).str()
}

fn main() {
	println(show.hello(Id(3)))
}
