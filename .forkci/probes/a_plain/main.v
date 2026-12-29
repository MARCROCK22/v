struct P { x int y string }
fn (p P) add(q P) P { return P{p.x + q.x, p.y + q.y} }
fn main() {
	a := [P{1, 'a'}, P{2, 'b'}]
	mut m := map[string]P{}
	for p in a { m[p.y] = p.add(p) }
	println(m)
}
