type Outer = []Inner

type Inner = []Outer

fn main() {
	x := Outer([]Inner{})
	println(x.len)
	println('${x.len} done')
}
