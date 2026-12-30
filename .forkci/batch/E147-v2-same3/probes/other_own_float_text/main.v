module main

const ratio = 1.5

fn main() {
	println(ratio)
	$if ratio == 1.50 {
		println('0 then')
	} $else {
		println('0 else')
	}
}
