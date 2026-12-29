import mid
import other
import value { Value, Real }

fn f[T]() string { $if T is Value { return 'Value' } $else $if T is Real { return 'Real' } $else { return 'no' } }

fn main() {
	other.touch()
	println('${f[Value]()}${f[Real]()}${f[int]()}')
}
