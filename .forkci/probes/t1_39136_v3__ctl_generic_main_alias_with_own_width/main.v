import ids

type Id = string

fn (i Id) str() string {
	return 'main-id(${string(i)})'
}

type Width = string

fn (w Width) str() string {
	return 'main-w(${string(w)})'
}

fn main() {
	ids.show(Id('hi'))
	ids.show(ids.Id(7))
}
