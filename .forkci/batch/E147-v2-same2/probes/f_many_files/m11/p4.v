module m11

import cfg

$if cfg.on {
	const t_4 = 'T'
} $else {
	const t_4 = 'F'
}

fn pad_4_0(n int) int {
	return n + 0
}

fn pad_4_1(n int) int {
	return n + 1
}

fn pad_4_2(n int) int {
	return n + 2
}

fn pad_4_3(n int) int {
	return n + 3
}

fn pad_4_4(n int) int {
	return n + 4
}

fn pad_4_5(n int) int {
	return n + 5
}

fn pad_4_6(n int) int {
	return n + 6
}

fn pad_4_7(n int) int {
	return n + 7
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
