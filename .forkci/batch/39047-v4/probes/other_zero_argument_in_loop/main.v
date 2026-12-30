type Value = ?string | int

fn payload_len[P](_ ?P) int {
	$if P is string {
		return 6
	} $else {
		return 1
	}
}

fn describe[T](_ T) []int {
	mut out := []int{}
	$if T is $sumtype {
		$for v in T.variants {
			$if v.typ is $option {
				out << payload_len($zero(v.typ))
			}
		}
	}
	return out
}

fn main() {
	println(describe(Value(1)))
}
