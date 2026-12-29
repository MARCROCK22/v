import x.json2
import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	v := json2.decode[Value]('{"n":3}')!
println('${v.n}')
}
