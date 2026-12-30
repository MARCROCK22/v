import cfg

fn main() {
	$if cfg.mask & 1 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
}
