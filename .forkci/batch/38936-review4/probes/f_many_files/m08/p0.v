module m08

import other as cfg

$if cfg.on {
	const t_0 = 'T'
} $else {
	const t_0 = 'F'
}

fn pad_0_0(n int) int {
	return n + 0
}

fn pad_0_1(n int) int {
	return n + 1
}

fn part_0() string {
	mut s := '${0}'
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
