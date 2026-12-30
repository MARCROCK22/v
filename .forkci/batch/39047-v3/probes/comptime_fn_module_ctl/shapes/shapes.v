module shapes

fn size[P](_ ?P) int {
	return int(sizeof(P))
}

fn same[T](x T) T {
	return x
}

pub fn sizes[T](_ T) []int {
	mut out := []int{}
	$if T is $sumtype {
		$for v in T.variants {
			$if v.typ is $option {
				option_value := $zero(v.typ)
				out << size(option_value)
			} $else {
				candidate := $zero(v.typ)
				copied := same(candidate)
				out << int(sizeof(copied))
			}
		}
	}
	return out
}

pub fn fields[T](_ T) []string {
	mut out := []string{}
	$if T is $struct {
		$for field in T.fields {
			value := $zero(field.typ)
			out << '${field.name}=${same(value)}'
		}
	}
	return out
}
