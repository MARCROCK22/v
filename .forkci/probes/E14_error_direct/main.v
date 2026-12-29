import other

fn main() {
	println(other.describe(other.Error(1)))
	println(Error{}.code())
}
