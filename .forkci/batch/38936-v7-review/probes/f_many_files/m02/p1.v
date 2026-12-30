module m02

import cfg
import sync

$if cfg.on {
	const t_1 = 'T'
} $else {
	const t_1 = 'F'
}

fn pad_1_0(n int) int {
	return n + 0
}

fn pad_1_1(n int) int {
	return n + 1
}

fn pad_1_2(n int) int {
	return n + 2
}

fn pad_1_3(n int) int {
	return n + 3
}

fn pad_1_4(n int) int {
	return n + 4
}

fn pad_1_5(n int) int {
	return n + 5
}

fn pad_1_6(n int) int {
	return n + 6
}

fn pad_1_7(n int) int {
	return n + 7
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
