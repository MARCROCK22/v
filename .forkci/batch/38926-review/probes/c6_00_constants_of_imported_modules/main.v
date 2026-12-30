import lib
import other as o
import a.deep
import a.b.deeper as d

fn main() {
	$for x in lib.names {
		println(x)
	}
	$for x in lib.limits.fields {
		println(x)
	}
	$for x in lib.limits.inner.fields {
		println(x)
	}
	$for x in o.names {
		println(x)
	}
	$for x in o.limits.fields {
		println(x)
	}
	$for x in o.limits.inner.fields {
		println(x)
	}
	$for x in deep.names {
		println(x)
	}
	$for x in deep.limits.fields {
		println(x)
	}
	$for x in deep.limits.inner.fields {
		println(x)
	}
	$for x in d.names {
		println(x)
	}
	$for x in d.limits.fields {
		println(x)
	}
}
