import geo

fn main() {
	mut o := ?geo.Vecs(geo.Vecs([geo.Vec{1}]))
	if o != none {
		o[0] += geo.Vec{10}
		println(o[0].x)
	}
}
