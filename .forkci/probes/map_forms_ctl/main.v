import mid
import other
import value { Value, Real }

fn main() {
	other.touch()
	mut m := map[string]Value{} m['a'] = Value{} m['b'].n++ n := {'a': Value{}} o := map[string][]Value{} p := {'a': Real{}} println('${m["a"].n}${m["b"].n}${n["a"].n}${m["z"].n}${o["x"].len}${value.name(p["a"] or { Real("") })}')
}
