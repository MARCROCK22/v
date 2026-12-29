module main

fn f() ?map[string]int {
	return none
}

fn main() {
	println(f() or { {
		'a'
	} })
}
