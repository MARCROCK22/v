module m05

import other as cfg

$if cfg.on {
	const t_3 = 'T'
} $else {
	const t_3 = 'F'
}

fn pad_3_0(n int) int {
	return n + 0
}

fn pad_3_1(n int) int {
	return n + 1
}

fn pad_3_2(n int) int {
	return n + 2
}

fn pad_3_3(n int) int {
	return n + 3
}

fn pad_3_4(n int) int {
	return n + 4
}

fn pad_3_5(n int) int {
	return n + 5
}

fn pad_3_6(n int) int {
	return n + 6
}

fn pad_3_7(n int) int {
	return n + 7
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
