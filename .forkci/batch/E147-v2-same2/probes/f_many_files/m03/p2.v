module m03

import cfg

$if cfg.on {
	const t_2 = 'T'
} $else {
	const t_2 = 'F'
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
