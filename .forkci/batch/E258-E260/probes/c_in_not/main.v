fn flag() ?bool {
	return none
}

const x = !(flag() or { false })

fn main() {
	println(x)
}
