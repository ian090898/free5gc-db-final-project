# free5GC DB Access Abstraction — Final Project

**Team:** DB Team (郭少庭、喻紘羿、張荏荃、馬資閔)

This project decouples free5GC business logic from database-specific APIs using database interfaces, factories and backend implementations. NRF, UDR, PCF, CHF, BSF, SCP and Webconsole include MongoDB and PostgreSQL implementations. The remaining NFs retain their upstream implementations. The source is a fixed integration snapshot of the experiment versions, not a claim that every component supports PostgreSQL.

## Source and build

All NF and Webconsole source files are included as ordinary files, with no nested Git submodules. See [VERSIONS.md](VERSIONS.md) and [VERSIONS.tsv](VERSIONS.tsv) for the exact original commits. The root Makefile uses the manifest for version linker metadata rather than submodule status.

Use a Linux free5GC development environment with Go 1.26.2 or later and the upstream runtime requirements (including gtp5g for UPF, as applicable). Webconsole also needs the Node.js/tooling specified by its frontend. From the repository root:

```sh
make nfs
make webconsole
```

The upstream configuration files are retained. For an actual deployment, review the addresses, interfaces, certificates and database credentials.

**Runtime certificates:** the 14 upstream example private-key files (`cert/*.key`) are intentionally excluded from this public submission. The original public certificates and public key are retained as references only. Before running services that require TLS, IPsec or token-signing keys, generate your own appropriate key pairs, certificate chain and trust roots locally and update the NF configuration paths accordingly. Do not commit private keys. This exclusion does not affect the NF or database backend source code.

## Database selection

The abstracted components support `configuration.db.type`. Keep the existing MongoDB deployment settings or specify a database block:

```yaml
configuration:
  db:
    type: mongodb
    mongodb:
      name: free5gc
      url: mongodb://127.0.0.1:27017
```

For PostgreSQL, create the database and appropriate database role beforehand. NRF, PCF, CHF, BSF, SCP and Webconsole use `configuration.db.postgresql.url`:

```yaml
configuration:
  db:
    type: postgresql
    postgresql:
      url: postgresql://USER:PASSWORD@127.0.0.1:5432/free5gc
```

UDR uses `dsn` and `schema` instead of `url`:

```yaml
configuration:
  db:
    type: postgresql
    postgresql:
      dsn: postgresql://USER:PASSWORD@127.0.0.1:5432/free5gc
      schema: udr
```

Replace USER and PASSWORD with local credentials and use deployment-appropriate TLS settings. Apply UDR's [initial schema migration](NFs/udr/internal/db/postgresql/migrations/001_init.sql) before starting UDR, as described in its [database documentation](NFs/udr/internal/db/README.md). Webconsole's `udrSchema` must match UDR's schema; PCF, CHF and Webconsole must use compatible shared policy-table database/schema settings. See the [NRF PostgreSQL documentation](NFs/nrf/docs/postgresql.md) and [Webconsole example config](webconsole/config/webuicfg.yaml).

Switching backends does not migrate stored data automatically. Other unmodified NFs may retain MongoDB dependencies. No previous experiment branches or duplicate baseline trees are included.

---

## Original free5GC project documentation

<p align="center">
<a href="https://free5gc.org"><img width="40%" src="https://forum.free5gc.org/uploads/default/original/1X/324695bfc6481bd556c11018f2834086cf5ec645.png" alt="free5GC"/></a>
</p>

<p align="center">
<a href="https://github.com/free5gc/free5gc/releases"><img src="https://img.shields.io/github/v/release/free5gc/free5gc?color=orange" alt="Release"/></a>
<a href="https://github.com/free5gc/free5gc/blob/master/LICENSE.txt"><img src="https://img.shields.io/github/license/free5gc/free5gc?color=blue" alt="License"/></a>
<a href="https://forum.free5gc.org"><img src="https://img.shields.io/discourse/topics?server=https%3A%2F%2Fforum.free5gc.org&color=lightblue" alt="Forum"/></a>
<a href="https://www.codefactor.io/repository/github/free5gc/free5gc"><img src="https://www.codefactor.io/repository/github/free5gc/free5gc/badge" alt="CodeFactor" /></a>
<a href="https://github.com/free5gc/free5gc/pulls"><img src="https://img.shields.io/badge/PRs-Welcome-brightgreen" alt="PRs Welcome"/></a>
<a href="https://www.bestpractices.dev/projects/9435"><img src="https://www.bestpractices.dev/projects/9435/badge"></a>
</p>

## What is free5GC

The free5GC (a Linux Foundation project) is an open-source project for 5th generation (5G) mobile core networks. The ultimate goal of this project is to implement the 5G core network (5GC) defined in 3GPP Release 15 (R15) and beyond.

For more information, please refer to [free5GC official site](https://free5gc.org/).

## Documentation

For document, please refer to [free5gc.org/guide/](https://free5gc.org/guide/).

## Discussion

For questions and support please use the [official forum](https://forum.free5gc.org). The issue list of this repo is exclusively for bug reports and feature requests.

## Contributing

We welcome you for contribution via [GitHub Pull Request](https://github.com/free5gc/free5gc/pulls).

## Release Note

Detailed changes for each release are documented in the [release notes](https://github.com/free5gc/free5gc/releases).

## License

free5GC is now under [Apache 2.0](https://github.com/free5gc/free5gc/blob/master/LICENSE.txt) license.
