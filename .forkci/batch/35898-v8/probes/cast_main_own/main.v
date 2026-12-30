import other
import mid

type Value = bool | string

fn main() {
	other.touch()
	a := mid.conv[Value](0)
	b := mid.conv[Value](1)
	println('${a is string} ${b is string}')
}
