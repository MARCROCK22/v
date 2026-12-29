import mid
import other
import value
import value2 { Value }

struct E { mid.Holder }
struct F { mid.Holder2 }

fn main() {
	other.touch()
	e := E{} f := F{} g := E{ a: 1 } h := F{ a: 1 } println('${Value{}.n}${e.v.n}${f.v.n}${g.v.n}${h.v.n}${value.name(g.r)}${value2.name(h.r)}')
}
