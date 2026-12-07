# TSPLIB95 Asymmetric TSP Benchmark Attribution

The twelve `.atsp` files in this directory (`br17`, `ftv33`, `ftv35`, `ftv38`, `p43`, `ftv44`, `ftv47`, `ry48p`, `ft53`, `ftv55`, `ftv64`, `ft70`) are unmodified standard benchmark instances from **TSPLIB95** (Gerhard Reinelt, *TSPLIB—A Traveling Salesman Problem Library*, ORSA Journal on Computing 3(4):376–384, 1991; Heidelberg University).

Every file was downloaded and bit-exact SHA-256 cross-verified across two independent public TSPLIB95 mirrors (`rhgrant10/tsplib95` and `pdrozdowski/TSPLib.Net`) on 2026-12-07:

| Instance | Dimension ($n$) | Proven Optimum | Off-Diagonal Weight Range | Verified SHA-256 |
|---|---:|---:|---|---|
| `br17.atsp` | 17 | 39 | `[0, 74]` (`+1` shift for wire) | `f0f2dafb775556205b40ee3f8c00a3cf886befa15dfed3c95810f6739abae3e5` |
| `ftv33.atsp` | 34 | 1286 | `[7, 332]` | `4d23e2b99043503fa7325bdd69d8ce5e6f7f55df33c63533ed993d460332171d` |
| `ftv35.atsp` | 36 | 1473 | `[7, 332]` | `a651b60f0360a62593cece7060f74fd70e4a9887174e395f5437758105d32dcf` |
| `ftv38.atsp` | 39 | 1530 | `[7, 332]` | `47a9928115dd2b3e695fcad89814f23a29f509ae063497cbc54e48f3e460a118` |
| `p43.atsp` | 43 | 5620 | `[0, 5160]` (`+1` shift for wire) | `ae4f0a699d814c6af4ea6d778fb9362a3d3557b8fee4101c920602c95a06ca7a` |
| `ftv44.atsp` | 45 | 1613 | `[7, 332]` | `83392ff37fe9bb598ca51ebcdd719f2db1bf4dd7a10fac57f53d7e69147bfd3f` |
| `ftv47.atsp` | 48 | 1776 | `[7, 348]` | `ccd0e992527d5a86fa29e33c9bd21c2d2dc7ce079530ffee4f1e4dd4588220be` |
| `ry48p.atsp` | 48 | 14422 | `[54, 2782]` | `e0dd326f1ece86d43057436a59a16412a2a69f54b147fa5eab94c2bbfb438928` |
| `ft53.atsp` | 53 | 6905 | `[21, 1834]` | `692ae545e226d88aa095e3e726c8a1dadf4ecc9b97852d0cdbb2ca2a98dd2634` |
| `ftv55.atsp` | 56 | 1608 | `[6, 324]` | `954969dff77014d98d44f76915f06401664b933100b14a06aa2803e36bc82beb` |
| `ftv64.atsp` | 65 | 1839 | `[5, 348]` | `b6758f9e2d78e6f3b989fcb311db3d91b049ab45dddf9fd7e85dbd6318b1fd4d` |
| `ft70.atsp` | 70 | 38673 | `[331, 2588]` | `2cec2439b11f76d7de850d752c2f1636af0bee396f08674ce5d95c0785bede7b` |
