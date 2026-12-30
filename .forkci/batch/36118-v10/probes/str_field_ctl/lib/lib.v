module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub interface Shower {
	str() string
}

pub fn fields[T](_ T) string {
	mut o := []string{}
	$for f in T.fields {
		$if f.typ is Shower {
			o << f.name
		}
	}
	return o.join(',')
}
