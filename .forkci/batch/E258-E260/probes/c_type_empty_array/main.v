fn many() ?[]string {
	return none
}

const x = many() or { [] }

fn main() {
	println(x.len)
}
