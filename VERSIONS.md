# Fixed source versions

The following 17 source repositories were checked out at the exact commits below before copying their tracked files into this single repository.

The original free5gc gitlinks were removed for the course submission. `VERSIONS.tsv` is the machine-readable version manifest used by the root Makefile.

| Path | Source | Commit SHA |
|---|---|---|
| `.` | [upstream](https://github.com/free5gc/free5gc) | [`bd50ae500d0bcd44a39a2424526374a40aa86ccf`](https://github.com/free5gc/free5gc/commit/bd50ae500d0bcd44a39a2424526374a40aa86ccf) |
| `NFs/amf` | [upstream](https://github.com/free5gc/amf) | [`444f15dfa4b2bbe9c26befeadabf7997b9ecc393`](https://github.com/free5gc/amf/commit/444f15dfa4b2bbe9c26befeadabf7997b9ecc393) |
| `NFs/ausf` | [upstream](https://github.com/free5gc/ausf) | [`9fa00e31e4731e4f71883d325ffbb924f2efc42f`](https://github.com/free5gc/ausf/commit/9fa00e31e4731e4f71883d325ffbb924f2efc42f) |
| `NFs/bsf` | [PR #17](https://github.com/free5gc/bsf/pull/17) | [`ff3bcdc37829bcb052cb6d57bbd85f46f0ea3d5d`](https://github.com/free5gc/bsf/commit/ff3bcdc37829bcb052cb6d57bbd85f46f0ea3d5d) |
| `NFs/chf` | [PR #96](https://github.com/free5gc/chf/pull/96) | [`658b4c6ade1130a8cd2bf073dc8f72ab0e955035`](https://github.com/free5gc/chf/commit/658b4c6ade1130a8cd2bf073dc8f72ab0e955035) |
| `NFs/n3iwf` | [upstream](https://github.com/free5gc/n3iwf) | [`5e415eee28318aadfcf786be4f859fedbfd36210`](https://github.com/free5gc/n3iwf/commit/5e415eee28318aadfcf786be4f859fedbfd36210) |
| `NFs/nef` | [upstream](https://github.com/free5gc/nef) | [`99946ff7b48e2ad94816be1df7d27eb4cde7e912`](https://github.com/free5gc/nef/commit/99946ff7b48e2ad94816be1df7d27eb4cde7e912) |
| `NFs/nrf` | [PR #113](https://github.com/free5gc/nrf/pull/113) | [`4c91b2288c3c7e2c38abccfc4dced9b334e94132`](https://github.com/free5gc/nrf/commit/4c91b2288c3c7e2c38abccfc4dced9b334e94132) |
| `NFs/nssf` | [upstream](https://github.com/free5gc/nssf) | [`ce320cf2e1499ce0ee8ba437ed0546244a467533`](https://github.com/free5gc/nssf/commit/ce320cf2e1499ce0ee8ba437ed0546244a467533) |
| `NFs/pcf` | [PR #112](https://github.com/free5gc/pcf/pull/112) | [`1d54de86e1c6e7aa49da065216225c79e19c558e`](https://github.com/free5gc/pcf/commit/1d54de86e1c6e7aa49da065216225c79e19c558e) |
| `NFs/scp` | [PR #12](https://github.com/free5gc/scp/pull/12) | [`0289c192dc63e1bb9ce38b8f45b0f0919f5d7493`](https://github.com/free5gc/scp/commit/0289c192dc63e1bb9ce38b8f45b0f0919f5d7493) |
| `NFs/smf` | [upstream](https://github.com/free5gc/smf) | [`245a56b5f239d019293c18c3533fbc94108ccf48`](https://github.com/free5gc/smf/commit/245a56b5f239d019293c18c3533fbc94108ccf48) |
| `NFs/tngf` | [upstream](https://github.com/free5gc/tngf) | [`6235635166881d26fe7f1d4338e51d1fed87fe18`](https://github.com/free5gc/tngf/commit/6235635166881d26fe7f1d4338e51d1fed87fe18) |
| `NFs/udm` | [upstream](https://github.com/free5gc/udm) | [`0761bf7248d2e32efcc15028b89371feeba4afbf`](https://github.com/free5gc/udm/commit/0761bf7248d2e32efcc15028b89371feeba4afbf) |
| `NFs/udr` | [PR #91](https://github.com/free5gc/udr/pull/91) | [`80626ad4b054d6679f11e7c782046a856a6c9423`](https://github.com/free5gc/udr/commit/80626ad4b054d6679f11e7c782046a856a6c9423) |
| `NFs/upf` | [upstream](https://github.com/free5gc/go-upf) | [`64e063dbf81a6c292199d27428048f549ef69a80`](https://github.com/free5gc/go-upf/commit/64e063dbf81a6c292199d27428048f549ef69a80) |
| `webconsole` | [PR #255](https://github.com/free5gc/webconsole/pull/255) | [`97b0a682825881c353be5f5b0cea2d5b20b6ebd8`](https://github.com/free5gc/webconsole/commit/97b0a682825881c353be5f5b0cea2d5b20b6ebd8) |

## Scope

NRF, UDR, PCF, CHF, BSF, SCP, and Webconsole use the specified database abstraction commits. SMF uses the specified upstream commit. Other NFs retain the original gitlinks from free5gc bd50ae5.

No experiment branches or earlier baseline copies are included.
