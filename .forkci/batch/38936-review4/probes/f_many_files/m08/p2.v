module m08

import cfg

$if cfg.on {
	const t_2 = 'T'
} $else {
	const t_2 = 'F'
}

fn pad_2_0(n int) int {
	return n + 0
}

fn pad_2_1(n int) int {
	return n + 1
}

fn pad_2_2(n int) int {
	return n + 2
}

fn pad_2_3(n int) int {
	return n + 3
}

fn pad_2_4(n int) int {
	return n + 4
}

fn pad_2_5(n int) int {
	return n + 5
}

fn pad_2_6(n int) int {
	return n + 6
}

fn pad_2_7(n int) int {
	return n + 7
}

fn chan_2() int {
	c := chan int{cap: 1}
	c <- 0
	return <-c
}

fn part_2() string {
	mut s := '${chan_2()}'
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
