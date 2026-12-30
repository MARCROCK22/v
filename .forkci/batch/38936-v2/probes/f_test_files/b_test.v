import cfg

fn test_b() {
	x := 1
	$if cfg.size == 6 {
		assert x == 2
	} $else {
		assert x == 1
	}
}
