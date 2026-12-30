module main

import shape

const depends = $if shape.on { 2 } $else { 3 }

$if depends == 2 {
	const chosen = 'c'
} $else {
	const chosen = 'd'
}

$if shape.off {
	fn f() string {
		return 'wrong'
	}
} $else $if chosen == 'c' {
	fn f() string {
		return 'top'
	}
}

fn main() {
	$if shape.size == 6 {
		println('six')
	} $else $if depends == 2 {
		println('two')
	} $else {
		println('wrong')
	}
	$if shape.size == 6 && depends == 2 {
		println('wrong')
	} $else $if depends == 3 {
		println('wrong')
	} $else $if chosen == 'c' {
		println('c')
	}
	println(f())
	s := $if shape.off { 'wrong' } $else $if depends == 2 { 'expr' } $else { 'wrong' }
	println(s)
}
