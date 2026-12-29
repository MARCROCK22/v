import mid
import other
import value2
import value { Value }

type SH = mid.Holder | int
type SI = mid.Holder2 | int

fn main() {
	other.touch()
	a := $zero(mid.Holder)
m := map[string]mid.Holder2{}
s := SH{}
t := SI{}
u := s as mid.Holder
w := t as mid.Holder2
println('${Value{}.n}${a.v.n}${m["x"].v.n}${u.v.n}${w.v.n}')
}
