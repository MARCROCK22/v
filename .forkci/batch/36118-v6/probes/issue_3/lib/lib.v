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

fn run_guard[G Guard](mut g G) ! {
	g.check()!
}

pub fn guards[T](proto T) int {
	mut n := 0
	$for field in T.fields {
		$if field.typ is Guard {
			mut g := proto.$(field.name)
			run_guard(mut g) or {}
			n++
		}
	}
	return n
}
