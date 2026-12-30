module sites

import cfg

pub fn name_of[T](x T) string {
	$if T is int && cfg.size == 5 {
		return 'int five'
	} $else $if cfg.size == 6 {
		return 'six'
	} $else {
		return 'other'
	}
}

pub fn plain() string {
	$if cfg.ratio > 1.2 && cfg.letter == `a` && cfg.name == 'x' {
		return 'all'
	} $else {
		return 'not all'
	}
}
