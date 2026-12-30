module main

type Num = int

const size = 5

const a = $if Num is int && size == 5 { 1 } $else { 0 }

fn main() {
	println(a)
	$if Num is int && size == 5 {
		println('then')
	} $else {
		println('else')
	}
}
