module main

const debug = $d('my_debug', false)
const level = $d('my_level', 3)
const label = $d('my_label', 'none')
const is_windows = $if windows { true } $else { false }
const alias = level

fn main() {
	$if debug {
		print('t')
	} $else {
		print('f')
	}
	$if level == 3 {
		print('t')
	} $else {
		print('f')
	}
	$if level > 5 {
		print('t')
	} $else {
		print('f')
	}
	$if label == 'none' {
		print('t')
	} $else {
		print('f')
	}
	$if is_windows {
		print('t')
	} $else {
		print('f')
	}
	$if alias == 3 {
		print('t')
	} $else {
		print('f')
	}
	println('')
}
