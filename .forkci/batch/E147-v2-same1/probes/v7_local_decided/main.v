module main

fn main() {
	local := -7
	$if local == -7 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if local == 7 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if local ** 2 == 49 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if local << 1 == -14 {
		println('3 then')
	} $else {
		println('3 else')
	}
	println(local)
}
