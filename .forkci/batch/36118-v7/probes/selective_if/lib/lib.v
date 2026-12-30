module lib

import other { Ban }

pub interface Guard {
	check() string
}

pub interface Reasoned {
	reason string
}

pub fn own() Ban {
	return Ban{}
}

pub fn guarded[T](_ T) string {
	mut o := ''
	$if T is Guard {
		o += 'guard '
	}
	$if T is Reasoned {
		o += 'reasoned '
	}
	return o + 'end'
}
