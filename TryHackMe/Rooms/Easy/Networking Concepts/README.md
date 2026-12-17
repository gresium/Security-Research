# Networking Concepts

**Difficulty:** Easy
**Platform:** TryHackMe

## What the room teaches

The foundations needed to reason about network traffic: the OSI and TCP/IP models, addressing, packets, and how data moves between devices.

## Tools

This is primarily a guided learning room. Use the diagrams and interactive questions; no external scanning tools are required. A packet viewer such as Wireshark is useful only if a task supplies traffic to inspect.

## Step-by-step study notes

1. Work through the networking overview and identify the role of a host, switch, router, and server.
2. Map encapsulation through the OSI layers: application data is wrapped by transport, network, and link-layer information before transmission; receiving devices unwrap it in reverse.
3. Compare OSI's seven conceptual layers with TCP/IP's practical layer model. For each task example, name the layer where the protocol or device operates.
4. Practise distinguishing an IP address (logical network address) from a MAC address (local-link hardware address), and a port number (application/service endpoint).
5. Trace a simple client-to-server exchange: resolve the destination if needed, route packets between networks, deliver to the correct host, then use the transport port to reach the application.
6. Answer the room questions using the layer/address distinction, and note which layer changes at each hop versus which information identifies the end-to-end service.

## Key checks

- Routers forward between IP networks; switches forward frames within a LAN.
- TCP provides ordered, reliable delivery; UDP has lower overhead without TCP's delivery guarantees.
- A port identifies a transport-layer service endpoint, not a physical connection.

## Apply OSI/TCP-IP reasoning
When a room symptom appears, classify it by layer. Name resolution is DNS/application support; addressing and routing operate at the network layer; TCP/UDP and ports identify transport; HTTP/SSH are application protocols. For a failed connection, check in order: target address, local configuration, route, port reachability, service response, and application behavior. Use `ipconfig`/`ip a`, `ping`, `traceroute`, and a targeted port check only as the room allows. A successful ping does not prove the application is healthy.

## Choosing the next hop

**Practice scenario** · A host at 192.0.2.10/26 sends to 192.0.2.70.

The local block spans .0 through .63. With a default route and no more specific route, traffic goes to the gateway.

**How to verify** · Compare the frame destination MAC with the IP destination. The first identifies the local next hop, the second the remote host.

[Back to Easy rooms](../README.md)
