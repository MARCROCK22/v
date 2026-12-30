module lib

pub struct Ban {
pub:
	reason string
}

pub fn (mut b Ban) check() ! {
}

pub interface Guard {
mut:
	check() !
}

pub interface Named {
	reason string
}

fn run_guard[G Guard](mut g G) ! {
	g.check()!
}

pub fn guards[T](proto T) string {
	mut out := ''
	$for field in T.fields {
		$if field.typ is Guard {
			mut g := proto.$(field.name)
			run_guard(mut g) or {}
			out += '${field.name}:guard '
		}
		$if field.typ !is Guard {
			out += '${field.name}:no '
		}
		$if field.typ is Named {
			out += '${field.name}:named '
		}
		$if field.typ is Ban {
			out += '${field.name}:libban '
		}
	}
	return out
}

pub fn direct[T](v T) string {
	mut out := ''
	$if T is Guard {
		mut g := v
		g.check() or {}
		out += 'guard '
	} $else {
		out += 'no '
	}
	$if T is Named {
		out += v.reason
	}
	return out
}

pub fn variants[T](v T) string {
	mut out := ''
	$for x in T.variants {
		$if x.typ is Guard {
			out += 'guard '
		} $else {
			out += 'no '
		}
	}
	return out
}

pub fn own() string {
	return guards(Own{}) + direct(Ban{})
}

pub struct Own {
	b Ban
}
