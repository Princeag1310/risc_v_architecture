# 2025-11-03T16:08:09.487308100
import vitis

client = vitis.create_client()
client.set_workspace(path="MandI_Project")

comp = client.create_hls_component(name = "MandI_Project",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="MandI_Project")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

