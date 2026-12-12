# OceanDB: A Marine Spatiotemporal Text-to-SQL Benchmark

## Overview

OceanDB is a domain-specific marine spatiotemporal database and text-to-SQL benchmark introduced in our paper. It is designed to evaluate text-to-SQL methods on marine observational data, where relationships between tables often depend on shared observation dates and spatial locations rather than explicit keys.

This repository contains the publicly released OceanDB benchmark resources, including the database schema, question/SQL annotations, and evaluation documentation.

## Version and Consistency with the Paper

**Important note on dataset versions.**

An earlier public release of OceanDB was not synchronized with the version used in our paper's evaluation. That older release included explicit table names and spatial tolerances in some test questions, which could simplify schema linking and reduce the need to infer implicit spatiotemporal relationships.

In the evaluation version used in the paper, explicit table names and spatial tolerances were **removed** from the evaluation questions. The current public release has been updated to be consistent with the evaluation version.

If you downloaded an earlier version, please replace it with the current release.

We will continue to monitor and improve the quality of the released dataset, including consistency checks, and will ensure that future releases remain synchronized with the evaluation version.

## What Is Included

- Database schema and structural information
- Benchmark questions and reference SQL queries
- Evaluation procedure and related documentation
- Metadata describing the benchmark structure

## Data Availability

The database schema and structural information are publicly released.

The underlying observational data cannot be made fully public because it involves the interests of the marine research institute and is subject to institutional and data-use restrictions. Access to the observational data may be considered under appropriate data-use agreements.

## Evaluation Setting

In the evaluation setting, models are **not** provided with explicit table names or spatial tolerances in the test questions. These details had already been removed from the evaluation questions. Please use the current release when reproducing or comparing with the results reported in the paper.

## Intended Use

This dataset is intended for research on:

- Domain-specific text-to-SQL generation
- Spatiotemporal reasoning over marine observational data
- Schema linking and implicit join inference
- SQL verification and correction

## Citation

If you use OceanDB in your research, please cite the corresponding paper. Citation information will be updated here once the paper's final bibliographic details are available.

## Contact

For questions about the dataset, evaluation procedure, or data-access requests, please contact the authors.

## Version History

- **Current release**: Synchronized with the evaluation version used in the paper. Explicit table names and spatial tolerances are removed from evaluation questions.
- **Earlier release**: Not synchronized with the evaluation version; may contain explicit table names and spatial tolerances in some test questions. Please do not use for reproduction.