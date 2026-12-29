import mid
import other
import value { Value, Real }

struct M {}
fn (m M) one() {}
fn (m M) two() {}

fn main() {
	other.touch()
	$for m in M.methods {
v := Value{}
println('${m.name}${v.n}') }
}
