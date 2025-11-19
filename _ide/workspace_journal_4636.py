# 2025-11-09T21:59:44.114310500
import vitis

client = vitis.create_client()
client.set_workspace(path="MandI_Project")

comp = client.get_component(name="MandI_Project")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

comp.run(operation="IMPLEMENTATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

