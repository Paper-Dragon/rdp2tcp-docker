# wiki

## remote desktop

```bash
xfreerdp /v:11.0.1.129:3389 /u:lunar /p:000000 /rdp2tcp:/opt/rdp2tcp/rdp2tcp-client-linux/rdp2tcp /drive:data,/opt/rdp2tcp
```

## create reserve port

```bash
cd /opt/provider-0.0.1/core-impl-linux/
./core
# listen on 44553
```

## add reserve port

```bash
cd /opt/rdp2tcp/tools
python rdp2tcp.py add reserve 127.0.0.1 44553 127.0.0.1 44553
```
