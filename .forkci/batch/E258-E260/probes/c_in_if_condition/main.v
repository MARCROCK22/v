fn flag() ?bool {
	return none
}

const x = if flag() or { true } { 'yes' } else { 'no' }

fn main() {
	println(x)
}
