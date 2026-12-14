Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B646606A336
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WTg63q+Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mXPGmwd9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OqI+72eF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eTaiwFMw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RecuyvHRJnNeflisGPamBWfSCPrhj4NhKyAhjIh9dew=; b=WTg63q+QY9/2IQY4uoCOInpaEg
	euSRB0q/H7l9eyXGVG/BCkkUZfLSI1EeEWCz3v7FjrrRxiXHxF4eks2tQIhUPVl9/1Xl10uSmcOBc
	Rty4ASMQKLlpJcspA2TDxn+vQxePEQt69hDU29AJngUszb2cMyf/IAv1KkzqyCwA3E1s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdAgT-000000005ec-2c1i;
	Mon, 14 Dec 2026 18:22:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdAgM-000000005eO-3FPz
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:21:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rxsrhWdayNC48iX3uptoXBPFUY2kZSPeOyfMUiiVTxI=; b=mXPGmwd9ZCe3bv7HcQ+Cs7r/8q
 9lJcGKWtR/CZgcyXRZHERoVODtRXw9QfpNbAZDGrU3gzZmpcgLKizUf+sIhHvJD1zaVETF0ayzadY
 vwIIdaNBQKktDPHh0nBkAv3ArOBk45xWCsGivWc4r1ONS+UA5qfasN9uzbkY8MiiPkE4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rxsrhWdayNC48iX3uptoXBPFUY2kZSPeOyfMUiiVTxI=; b=OqI+72eFdE6IxywwRlTNRKQy4d
 BhMuREU//uz5q8vdYr7b5rQpdxI1REZMovIUkKJRXpM3iuxEIDE8Of15FSRozdVhRTHUYsrSfN+S0
 JPqeCUSpMjhpL93qW7yRuijvMFCY3JMzzX609DGvYpgd/w7fXYzX+Z4yXwpQJgmeMTyc=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdAgL-000000005c7-0nCh for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:21:54 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so3062125e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 10:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797272506; x=1797877306; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rxsrhWdayNC48iX3uptoXBPFUY2kZSPeOyfMUiiVTxI=;
 b=eTaiwFMwKjdItHE3vGOs7Fc+CGezpvJ65+01y0xqgTGRD6qZNzPqunSAz5ticpXBXj
 su22quU/DFEEoMVf46wZrfa+0ZxH5oE+XZfPOJ8UVC5ZOeLn6oWiahjg8pZQOKRBBLRo
 VyTOoXVd/KFs9UraIBAEtD2obX5Ef/hMs4XxmJsLklGVos3EA3ZhQNT+hk5DTMBuNqqk
 eELOdLcO8H2gYzlZyokHTxxEOpVoD/9pn2HtnS4ZJZUImenQ0luNF8Vold0LVZXV2byy
 QrN0lepIrLUHaXD79aQfOR9W9UFzSVLeLBPXjZFUBFvVY5TKEt8NSznE4VyUu0chU9ac
 4KVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797272506; x=1797877306;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rxsrhWdayNC48iX3uptoXBPFUY2kZSPeOyfMUiiVTxI=;
 b=FuIe3D8UiC6sg1WaDxpllKTpzR7s0T331PR4tfMvXZ3Hzil3HPPrsZ+ebQVsxHYn78
 k5oeI0Klv6jajcOWTHugA8owoD0Ix4MOf/odAfIglZdlih0muI7Sfd40cjTSiNeBpAVP
 Kl22SiOzDX1otYllEPDaNzdxxo5vB3tAh4fkqKUxdxSlkHF5kAFAh2OG3MjMQqD4kEPS
 3QpAJsK1aOSNCxdX5y/+P+WbKHuHTw14p3gGYBanlmNcqkJ5kVrqcnjFLgcwoKjYhUUp
 Lri4LngMdMlwUuBTWedE0O29H1Fovu5ajcW06mUTbrJm1+gyW9QXu3KODjFM12lctvmR
 nIcg==
X-Gm-Message-State: APuU4Z/LnFWaBdryYDT53HKyzcicfCeEE1fBDrFi4CNGuAsTLXzzeyfP
 HZOKjN1J6+9l4YCxu4ZyXBRW6DZ21tzaHbTvhtunlbpboOUpOpv+Eh6c5O4j8RrNZZ/2VVC/2iX
 Nk5XFt1+mhUBy948qDWrpPXzN4e1nrC+c02Be83W+Os9WTKhdb+jaIdbvnElad0cAc2EXcpIrW0
 sIZoQfCw==
X-Gm-Gg: AZFdTZdvw9JRVPyKqLCbAFZdEa90kx+aEx1E4S7dejjElCbmwZEuE08fdnNRlNs+ubB
 EVpEtbw4qc2xhJbListCqcIZCLPFOH5LMHaYegn0hUfgs86sFsgVgVmbcsBeYgZdIChjkqkGbTU
 SMm0uiGXJYB5fs20/7Fo8Foj4nk20NqcOrwoZfKMogWtkmRHrwsa6VzYsK+FVnS+SInBJH4z1vn
 8kJ+ITq1ZUQwaSvklAg+28mTRqNrkL2Lz/6XicHfGIe92ayqCDnvovRVDV5sIZ+oxF+5L65Um4G
 zCPdi8L5dnThKbozjWNbB3ZfyJgXOAP8noo5YRNySeJvtwS5ET1mvKR1uD+JP3kCaPzXc+R1noT
 l+q4Swfa6WU/lllI5tlssVztR8dZox+FyXrH3oWjmFT2S/Ou1ytXSCYmjsmNLPKF5XQEpMIExGL
 crssw1aoRxKiLesOEOnKZNSHpxxQq19RYP0FbWyfkYOWPhE3L0aJB3WNnhUzWcxIheb0eO1qJGa
 bUbNbMti2I2LTdUnJXA3F6DezkbhqOESnM6J0GQUTD/2rm7E0IGMu8W3tjEL7ugt//0Bo/X3wUn
 q3jWZHTmreeQfkpa5Xc4D/QmlF8T9FcF7bcGDRgwgtUjfOs32/KUDty8UiqsnDUzHQIT/lSBW/6
 /OAaEZGnQrVVTliKfkO2ZWustD1M6Wcx0dQaNJAgWuYCvCwfvQDyNwzT195GxJ7crSfHtAc/6i4
 GMVE3or4fIzilMX08laf37yiW9HnNQ88ISM0SYsg==
X-Received: by 2002:a05:600c:a108:b0:4bb:5e8c:13bc with SMTP id
 5b1f17b1804b1-4bd8963ca11mr15966365e9.7.1797272506266; 
 Mon, 14 Dec 2026 10:21:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89772439sm15451555e9.15.2026.12.14.10.21.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:21:45 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 18:21:44 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee
X-Gerrit-Change-Number: 2402
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2402?usp=email>
X-Gerrit-Commit: 0c21576c26c595c4417d8645da5d1e3cb0bc8fcd
In-Reply-To: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
References: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1YjU1MmU2YmQwMGRiOTExMTYzZjdhODJhNzk4MjcxZmY0YmI5NGVlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f603feb94a61c5d02d4b4cd2194d1bb9d82a8a16-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdAgL-000000005c7-0nCh
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: use an IPv4
 data socket for UDP over SOCKS
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8510048734238010009=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8510048734238010009==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TnoFT6yOtSA="; charset=UTF-8

--TnoFT6yOtSA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you =
to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2402?usp=3Demail

to look at the new patch set (#2)=2E

The foll=
owing approvals got outdated and were removed:
Code-Review-1 by Frank Licht=
enheld


Change subject: socket: use an IPv4 data socket for UDP over SOCKS=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket: us=
e an IPv4 data socket for UDP over SOCKS

UDP over SOCKS only handles IPv4:=
 the relay address and the server
address in the UDP header=2E options=2Ec =
already forces IPv4 for it, but
create_socket() then set info=2Eaf to the f=
amily of the proxy address=2E
With --proto udp and --socks-proxy given as a=
n IPv6 address (a name is
resolved as IPv4 only) the data socket was IPv6, =
so:

- the server was resolved as IPv6, and a hostname with only an A
  rec=
ord didn't resolve
- the relayed source was written into the in4 fields of =
an IPv6
  address, so every reply was rejected
- sending to the IPv4 relay =
over the IPv6 socket fails on platforms
  other than Linux

Create the data=
 socket as IPv4=2E The control socket to the proxy keeps
the proxy's family=
, so bind_local() now gets the family of the socket
it binds=2E

Change-Id:=
 I5b552e6bd00db911163f7a82a798271ff4bb94ee
Signed-off-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
---
M src/openvpn/socket=2Ec
M src/openvpn/socket=2E=
h
2 files changed, 18 insertions(+), 11 deletions(-)


  git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/02/2402/2

diff --git a/src/=
openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ef267c2ad 100=
644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -174,7 +17=
4,7 @@
  */
 
 socket_descriptor_t
-create_socket_tcp(struct addrinfo *addr=
info)
+create_socket_tcp(const struct addrinfo *addrinfo)
 {
     socket_de=
scriptor_t sd;
 
@@ -260,20 +260,21 @@
     return sd;
 }
 
+/* af is the f=
amily of the socket to bind, which for UDP over SOCKS is the
+ * control so=
cket's */
 static void
-bind_local(const struct link_socket *sock)
+bind_lo=
cal(const struct link_socket *sock, const sa_family_t af)
 {
     /* bind t=
o local address/port */
     if (sock->bind_local)
     {
         if (sock=
->socks_proxy && sock->info=2Eproto =3D=3D PROTO_UDP)
         {
-         =
   socket_bind(sock->ctrl_sd, sock->info=2Elsa->bind_local, sock->info=2Eaf=
, "SOCKS", false,
-                        M_FATAL);
+            socket_bi=
nd(sock->ctrl_sd, sock->info=2Elsa->bind_local, af, "SOCKS", false, M_FATAL=
);
         }
         else
         {
-            socket_bind(sock->sd, s=
ock->info=2Elsa->bind_local, sock->info=2Eaf, "TCP/UDP",
+            socke=
t_bind(sock->sd, sock->info=2Elsa->bind_local, af, "TCP/UDP",
             =
            sock->info=2Ebind_ipv6_only, M_FATAL);
         }
     }
@@ -33=
0,7 +331,7 @@
 }
 
 static void
-create_socket(struct link_socket *sock, st=
ruct addrinfo *addr)
+create_socket(struct link_socket *sock, const struct =
addrinfo *addr)
 {
     /* Set af field of sock->info, so it always reflect=
s the address family
      * of the created socket */
@@ -338,6 +339,13 @@
=
 
     if (addr->ai_protocol =3D=3D IPPROTO_UDP || addr->ai_socktype =3D=3D=
 SOCK_DGRAM)
     {
+        /* UDP over SOCKS only carries IPv4 (relay and=
 server addresses), so
+         * the data socket is IPv4 whatever the pro=
xy's family is */
+        if (sock->socks_proxy)
+        {
+            s=
ock->info=2Eaf =3D AF_INET;
+        }
+
         /* With a SOCKS proxy the=
 local bind goes on the control socket instead
          * (see bind_local(=
)), so the UDP socket is created unbound then=2E */
         struct addrinf=
o *bind_addr =3D
@@ -347,8 +355,7 @@
                                      =
           sock->info=2Ebind_ipv6_only, false);
         sock->sockflags |=
=3D SF_GETADDRINFO_DGRAM;
 
-        /* Assume that control socket and data=
 socket to the socks proxy
-         * are using the same IP family */
+   =
     /* The control socket uses the proxy's family */
         if (sock->so=
cks_proxy)
         {
             /* Construct a temporary addrinfo to cre=
ate the socket,
@@ -358,14 +365,14 @@
             addrinfo_tmp=2Eai_sockty=
pe =3D SOCK_STREAM;
             addrinfo_tmp=2Eai_protocol =3D IPPROTO_TCP=
;
             sock->ctrl_sd =3D create_socket_tcp(&addrinfo_tmp);
-       =
     bind_local(sock);
+            bind_local(sock, (sa_family_t)addr->ai_=
family);
         }
     }
     else if (addr->ai_protocol =3D=3D IPPROTO_T=
CP || addr->ai_socktype =3D=3D SOCK_STREAM)
     {
         sock->sd =3D cr=
eate_socket_tcp(addr);
         socket_apply_options(sock->sd, &sock->socke=
t_buffer_sizes, sock->mark, sock->bind_dev);
-        bind_local(sock);
+  =
      bind_local(sock, sock->info=2Eaf);
     }
     else
     {
diff --git=
 a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E84ad8=
b5 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -402=
,7 +402,7 @@
  * Low-level functions
  */
 
-socket_descriptor_t create_soc=
ket_tcp(struct addrinfo *);
+socket_descriptor_t create_socket_tcp(const st=
ruct addrinfo *);
 
 /**
  * Create a UDP socket for @p af set up the way a=
 link socket is: --sndbuf/--rcvbuf,

-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2402?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee
Gerrit-Chang=
e-Number: 2402
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>

--TnoFT6yOtSA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #2</strong> to =
this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2402?usp=3Demail">View Change</a></p><p>The following approvals got outdate=
d and were removed:
Code-Review-1 by Frank Lichtenheld</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">soc=
ket: use an IPv4 data socket for UDP over SOCKS<br><br>UDP over SOCKS only =
handles IPv4: the relay address and the server<br>address in the UDP header=
=2E options=2Ec already forces IPv4 for it, but<br>create_socket() then set=
 info=2Eaf to the family of the proxy address=2E<br>With --proto udp and --=
socks-proxy given as an IPv6 address (a name is<br>resolved as IPv4 only) t=
he data socket was IPv6, so:<br><br>- the server was resolved as IPv6, and =
a hostname with only an A<br>  record didn&#39;t resolve<br>- the relayed s=
ource was written into the in4 fields of an IPv6<br>  address, so every rep=
ly was rejected<br>- sending to the IPv4 relay over the IPv6 socket fails o=
n platforms<br>  other than Linux<br><br>Create the data socket as IPv4=2E =
The control socket to the proxy keeps<br>the proxy&#39;s family, so bind_lo=
cal() now gets the family of the socket<br>it binds=2E<br><br>Change-Id: I5=
b552e6bd00db911163f7a82a798271ff4bb94ee<br>Signed-off-by: Razvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/socket=2Ec<br>M src/op=
envpn/socket=2Eh<br>2 files changed, 18 insertions(+), 11 deletions(-)<br><=
br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/02/2402/2</pre><pre style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;"><span>diff --git a/src/openvpn/socket=2Ec b/src/op=
envpn/socket=2Ec</span><br><span>index 27b4236=2E=2Ef267c2ad 100644</span><=
br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/soc=
ket=2Ec</span><br><span>@@ -174,7 +174,7 @@</span><br><span>  */</span><br>=
<span> </span><br><span> socket_descriptor_t</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-create_socket_tcp(struct addrinfo *addrinfo)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+create_socket_tcp(const str=
uct addrinfo *addrinfo)</span><br><span> {</span><br><span>     socket_desc=
riptor_t sd;</span><br><span> </span><br><span>@@ -260,20 +260,21 @@</span>=
<br><span>     return sd;</span><br><span> }</span><br><span> </span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/* af is the family of the socke=
t to bind, which for UDP over SOCKS is the</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * control socket&#39;s */</span><br><span> static v=
oid</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bind_local(const s=
truct link_socket *sock)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+bind_local(const struct link_socket *sock, const sa_family_t af)</span=
><br><span> {</span><br><span>     /* bind to local address/port */</span><=
br><span>     if (sock-&gt;bind_local)</span><br><span>     {</span><br><sp=
an>         if (sock-&gt;socks_proxy &amp;&amp; sock-&gt;info=2Eproto =3D=
=3D PROTO_UDP)</span><br><span>         {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            socket_bind(sock-&gt;ctrl_sd, sock-&gt;info=
=2Elsa-&gt;bind_local, sock-&gt;info=2Eaf, &quot;SOCKS&quot;, false,</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                        M_FA=
TAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            so=
cket_bind(sock-&gt;ctrl_sd, sock-&gt;info=2Elsa-&gt;bind_local, af, &quot;S=
OCKS&quot;, false, M_FATAL);</span><br><span>         }</span><br><span>   =
      else</span><br><span>         {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            socket_bind(sock-&gt;sd, sock-&gt;info=2Elsa-&g=
t;bind_local, sock-&gt;info=2Eaf, &quot;TCP/UDP&quot;,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            socket_bind(sock-&gt;sd, soc=
k-&gt;info=2Elsa-&gt;bind_local, af, &quot;TCP/UDP&quot;,</span><br><span> =
                        sock-&gt;info=2Ebind_ipv6_only, M_FATAL);</span><br=
><span>         }</span><br><span>     }</span><br><span>@@ -330,7 +331,7 @=
@</span><br><span> }</span><br><span> </span><br><span> static void</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-create_socket(struct link_soc=
ket *sock, struct addrinfo *addr)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+create_socket(struct link_socket *sock, const struct addrinfo=
 *addr)</span><br><span> {</span><br><span>     /* Set af field of sock-&gt=
;info, so it always reflects the address family</span><br><span>      * of =
the created socket */</span><br><span>@@ -338,6 +339,13 @@</span><br><span>=
 </span><br><span>     if (addr-&gt;ai_protocol =3D=3D IPPROTO_UDP || addr-=
&gt;ai_socktype =3D=3D SOCK_DGRAM)</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        /* UDP over SOCKS only carrie=
s IPv4 (relay and server addresses), so</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+         * the data socket is IPv4 whatever the proxy&#=
39;s family is */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (sock-&gt;socks_proxy)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            sock-&gt;info=2Eaf =3D AF_INET;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span>         /* With a SOCKS proxy the local b=
ind goes on the control socket instead</span><br><span>          * (see bin=
d_local()), so the UDP socket is created unbound then=2E */</span><br><span=
>         struct addrinfo *bind_addr =3D</span><br><span>@@ -347,8 +355,7 @=
@</span><br><span>                                                 sock-&gt=
;info=2Ebind_ipv6_only, false);</span><br><span>         sock-&gt;sockflags=
 |=3D SF_GETADDRINFO_DGRAM;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        /* Assume that control socket and data sock=
et to the socks proxy</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
         * are using the same IP family */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        /* The control socket uses the proxy&#39;s f=
amily */</span><br><span>         if (sock-&gt;socks_proxy)</span><br><span=
>         {</span><br><span>             /* Construct a temporary addrinfo =
to create the socket,</span><br><span>@@ -358,14 +365,14 @@</span><br><span=
>             addrinfo_tmp=2Eai_socktype =3D SOCK_STREAM;</span><br><span> =
            addrinfo_tmp=2Eai_protocol =3D IPPROTO_TCP;</span><br><span>   =
          sock-&gt;ctrl_sd =3D create_socket_tcp(&amp;addrinfo_tmp);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            bind_local(sock)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            bind_l=
ocal(sock, (sa_family_t)addr-&gt;ai_family);</span><br><span>         }</sp=
an><br><span>     }</span><br><span>     else if (addr-&gt;ai_protocol =3D=
=3D IPPROTO_TCP || addr-&gt;ai_socktype =3D=3D SOCK_STREAM)</span><br><span=
>     {</span><br><span>         sock-&gt;sd =3D create_socket_tcp(addr);</=
span><br><span>         socket_apply_options(sock-&gt;sd, &amp;sock-&gt;soc=
ket_buffer_sizes, sock-&gt;mark, sock-&gt;bind_dev);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        bind_local(sock);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        bind_local(sock, sock-&gt;inf=
o=2Eaf);</span><br><span>     }</span><br><span>     else</span><br><span> =
    {</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/soc=
ket=2Eh</span><br><span>index cc9519b=2E=2E84ad8b5 100644</span><br><span>-=
-- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</s=
pan><br><span>@@ -402,7 +402,7 @@</span><br><span>  * Low-level functions</=
span><br><span>  */</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-socket_descriptor_t create_socket_tcp(struct addrinfo *);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+socket_descriptor_t c=
reate_socket_tcp(const struct addrinfo *);</span><br><span> </span><br><spa=
n> /**</span><br><span>  * Create a UDP socket for @p af set up the way a l=
ink socket is: --sndbuf/--rcvbuf,</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail">change 240=
2</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I5b552e6bd00db911163f7a82a798271ff4bb94ee </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2402 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</bod=
y></html>
--TnoFT6yOtSA=--


--===============8510048734238010009==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8510048734238010009==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8510048734238010009==--

