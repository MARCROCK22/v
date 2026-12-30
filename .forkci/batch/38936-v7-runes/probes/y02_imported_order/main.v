import cfg

fn main() {
	$if cfg.letter < `c` {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if cfg.letter >= `b` {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.letter > `b` {
		println('2 then')
	} $else {
		println('2 else')
	}
}
