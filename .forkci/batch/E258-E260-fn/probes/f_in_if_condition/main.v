fn flag() ?bool {
	return none
}

fn main() {
	x := if flag() or { true } { 'yes' } else { 'no' }
	println(x)
}
