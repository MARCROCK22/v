import lib
import aaa
import value { Mode }


fn main() {
	println(int(Mode.on))
	mut m := Mode.off
	m = Mode.on
	println(m)
	println(aaa.Mode.z)
	assert lib.f() == 0
}
