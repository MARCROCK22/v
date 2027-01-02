import mid

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn main() {
	mid.show(Id('hi'))
	mid.own()
}
