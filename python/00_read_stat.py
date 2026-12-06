import pyreadstat

_, meta = pyreadstat.read_xport("data_raw/dxx.xpt", metadataonly=True)
for name, label in meta.column_names_to_labels.items():
    print(name, "|", label)