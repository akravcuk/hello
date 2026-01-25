from pynetdicom import AE, evt
from pynetdicom.sop_class import Verification

def handle_echo(event):
    print(">> C-ECHO received")
    return 0x0000

handlers = [
    (evt.EVT_C_ECHO, handle_echo)
]

ae = AE(ae_title=b"PY_ECHO_SCP")
ae.add_supported_context(Verification)

print("Starting DICOM echo SCP on 0.0.0.0:11112")
print("AE Title: PY_ECHO_SCP")

ae.start_server(
    ("0.0.0.0", 11112),
    evt_handlers=handlers,
    block=True
)