module lib

pub struct Ban {
pub:
	reason string
}

pub fn fields[T](v T) string {
	mut out := ''
	$for field in T.fields {
		$if field.typ is Ban {
			out += '${field.name} '
		}
	}
	return out
}

pub fn direct[T](v T) bool {
	$if T is Ban {
		return true
	}
	return false
}

pub fn list[T](v T) bool {
	$if T is []Ban {
		return true
	}
	return false
}
