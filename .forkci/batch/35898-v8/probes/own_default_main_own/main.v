import other
import mid

struct Own {
	name int = 5
}

fn main() {
	other.touch()
	g := mid.G[int]{}
	o := mid.Outer[int]{}
	println('${Own{}.name}${g.l.len} ${g.l[1].name} ${o.inner.l.len} ${o.inner.l[1].name}')
}
