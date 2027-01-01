import json, pathlib
def test_variants():
    v=json.loads(pathlib.Path("images/variants.json").read_text())
    names=[x["name"] for x in v["variants"]]
    assert names==["fristad","fristad-nvidia","fristad-gaming","fristad-nvidia-gaming"]
    assert v["channel_ci"]=="testing" and v["promotion"]=="stable"
    assert all(x["base"] in v["bases"] for x in v["variants"])
if __name__=="__main__": test_variants(); print("ok")
