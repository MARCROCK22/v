module m04

import cfg

$if cfg.on {
	const t_3 = 'T'
} $else {
	const t_3 = 'F'
}

fn pad_3_0(n int) int {
	return n + 0
}

fn embed_3() int {
	return $embed_file('data.txt').len - 4
}

fn part_3() string {
	mut s := '${embed_3()}'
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
