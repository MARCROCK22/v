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

pub fn fields[T](_ T) string {
	mut o := []string{}
	$for f in T.fields {
		$if f.typ is Guard {
			o << f.name
		}
	}
	return '${o}'
}
