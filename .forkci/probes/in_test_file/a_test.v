import mid
import other
import value { Value, Real }

fn test_a() {
	other.touch()
	assert Value{}.n == 7
	assert value.name(Real{}) == 'int'
	assert []Value{len: 2}[1].n == 7
	assert mid.make().n == 7
}
