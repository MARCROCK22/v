type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

fn main() {
	x := [1]
	println(x)
	println('${x}')
	println(x.str())
}
