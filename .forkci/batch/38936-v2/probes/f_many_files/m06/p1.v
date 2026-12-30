module m06

import other as cfg
import sync

$if cfg.on {
	const t_1 = 'T'
} $else {
	const t_1 = 'F'
}

fn lock_1() int {
	mut m := sync.new_mutex()
	m.lock()
	m.unlock()
	return 0
}

fn part_1() string {
	mut s := '${lock_1()}'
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
