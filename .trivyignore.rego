# Ignore availability-only CVEs in Alpine OS packages.
# See: UID2-8469
package trivy

import rego.v1

default ignore := false

ignore if {
	startswith(input.PkgIdentifier.PURL, "pkg:apk/")
	uid_shared_availability_only
}
