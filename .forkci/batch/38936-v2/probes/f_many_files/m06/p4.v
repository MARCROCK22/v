module m06

import other as cfg

$if cfg.on {
	const t_4 = 'T'
} $else {
	const t_4 = 'F'
}

fn closure_4(n int) int {
	f := fn [n] () int {
		return n - n
	}
	return f()
}

fn part_4() string {
	mut s := '${closure_4(3)}'
	$if cfg.size == 5 {
		s += 'a'
	} $else {
		s += 'b'
	}
	$if cfg.size == 6 {
		s += 'c'
	} $else $if cfg.name == 'x' {
		s += 'd'
	} $else {
		s += 'e'
	}
	return s
}
