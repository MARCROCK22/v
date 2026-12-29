import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	println('${sizeof(Value)}${sizeof(Value{})}${sizeof([]Value)}${__offsetof(Value, s)}${isreftype(Value)}${isreftype[Value]()}')
}
