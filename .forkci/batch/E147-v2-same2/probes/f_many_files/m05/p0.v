module m05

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

fn pad_0_2(n int) int {
	return n + 2
}

fn pad_0_3(n int) int {
	return n + 3
}

fn pad_0_4(n int) int {
	return n + 4
}

fn pad_0_5(n int) int {
	return n + 5
}

fn pad_0_6(n int) int {
	return n + 6
}

fn pad_0_7(n int) int {
	return n + 7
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
