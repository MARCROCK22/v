type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

fn main() {
	x := ?[]int([1])
	if x != none {
		println(x.str())
	}
}
