#ifndef FORMAT_H
#define FORMAT_H

#include "partition.h"

int partition_format(const char *iso_path, const PartitionTable *table);
int partition_import(const char *iso_path, const char *source, const PartitionTable *table);
int partition_copy_file(const char *iso_path, const PartitionTable *table, const char *spec);
int partition_add_efi_boot(const char *iso_path, const PartitionTable *table, int index, const char *efi_path);

#endif