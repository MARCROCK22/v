import cfg

fn test_a() {
	$if cfg.size == 5 {
		assert true
	} $else {
		assert false
	}
}
