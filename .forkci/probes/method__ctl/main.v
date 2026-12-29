import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	println('${Value{}.get()}${Value.make().n}${(Value{}).n}${unsafe { Value{} }.n}')
}
