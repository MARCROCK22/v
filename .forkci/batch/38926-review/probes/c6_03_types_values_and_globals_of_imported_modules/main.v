import a.deep
import other as o

fn show(l o.Limits) {
	$for f in l.fields {
		println('parameter ${f.name}')
	}
	$for f in l.inner.fields {
		println('field ${f.name}')
	}
}

fn main() {
	$for f in deep.Limits.fields {
		println('type ${f.name}')
	}
	$for f in o.Limits.fields {
		println('alias ${f.name}')
	}
	$for v in o.Color.values {
		println('value ${v.name}')
	}
	limits := o.limits
	$for f in limits.fields {
		println('local ${f.name}')
	}
	show(limits)
	$for w in o.words.split(' ') {
		println(w)
	}
}
