# 2025-11-19T16:37:41.954860300
import vitis

client = vitis.create_client()
client.set_workspace(path="MandI_Project")

comp = client.get_component(name="MandI_Project")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

