import mid
import other
import value { Value, Real }

const cv = Value{}
const cr = Real{}
const cl = [Value{}]
const cz = []Value{len: 2}
const cf = [2]Value{}
const cm = {'a': Value{}}

fn main() {
	other.touch()
	println('${cv.n}${value.name(cr)}${cl[0].n}${cz[1].n}${cf[1].n}${cm["a"].n}')
}
