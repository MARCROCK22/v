type Value = ?string | []int | int

comptime fn twice(x int) int {
	return x * 2
}

const doubled = twice(4)

fn payload_len[P](_ ?P) int {
	$if P is string {
		return 6
	} $else {
		return 1
	}
}

fn kind[T](x T) string {
	$if x is $array {
		return 'array'
	} $else {
		return typeof(x).name
	}
}

fn describe[T](x T) []string {
	mut out := []string{}
	$if T is $sumtype {
		$for v in T.variants {
			$if v.typ is $option {
				value := $zero(v.typ)
				out << 'option ${payload_len(value)}'
			} $else {
				candidate := $zero(v.typ)
				out << kind(candidate)
			}
		}
	} $else {
		out << 'plain ${kind(x)}'
	}
	return out
}

fn main() {
	println(doubled)
	println(describe(Value(1)))
	println(describe('a'))
}
