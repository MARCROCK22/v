module m00

import cfg

$if cfg.on {
	const t_0 = 'T'
} $else {
	const t_0 = 'F'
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
