import cfg

const letter = `b`

fn main() {
	$if cfg.letter in [`a`, `b`] {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if letter in [`a`, `b`] {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.letter !in [`a`, `b`] {
		println('2 then')
	} $else {
		println('2 else')
	}
}
