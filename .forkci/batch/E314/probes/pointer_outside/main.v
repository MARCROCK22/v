type Outer = &Inner

type Inner = []Outer

fn main() {
	x := Inner([]Outer{})
	println(x.len)
}
