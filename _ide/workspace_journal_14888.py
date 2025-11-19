# 2025-11-04T16:01:36.491619300
import vitis

client = vitis.create_client()
client.set_workspace(path="MandI_Project")

comp = client.get_component(name="MandI_Project")
comp.run(operation="PACKAGE")

comp.run(operation="IMPLEMENTATION")

