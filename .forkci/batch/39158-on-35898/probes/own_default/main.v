import other
import mid

fn main() {
	other.touch()
	g := mid.G[int]{}
	o := mid.Outer[int]{}
	println('${g.l.len} ${g.l[1].name} ${o.inner.l.len} ${o.inner.l[1].name}')
}
