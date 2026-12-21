Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4281606A330
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TX7G64Ze;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IYQuQHPX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Hxfj7r2j;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=c+2ZzYEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aA7eFxX49O/otlwqn7KneY2wccl0tSJNzwfGftmDyK4=; b=TX7G64Zek2ZEfEUnlxNOsWT37/
	pjD5zgHsd5TaPOq4Wlrv89KkKN1bWbmW133z4/H/S25bnaE4o9OYQZ1DatfaLtvFBzMa9Bt8CiJQK
	ePY/tcPCr9nZ2Jgtr/cJkHUgFVxFpFbUM+EK2TpdnXxwlxXaUbuiiotnu2jJT9mPTys0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfivD-0000000083Y-3sGz;
	Mon, 21 Dec 2026 19:19:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfivC-0000000083L-2sUc
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:19:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TSZAzPu8Fo4Wi/50DazkQgaVFLPVEdnMDL1bkcg2lhk=; b=IYQuQHPXuVPIWD8F85VeCksn/P
 2lvDRtANMBmVjVb1ooAKLHNc65ksncAFHaC9eH3ibCeSGtu78aCPY4IEqCIkqVT0BrfN5YDxvKcne
 WELBSe+rsvVSvXMD+2UXUuiZlQzihzPc2mmDmtfw/9tDXH0NNWipAtAZ4dyhwlqeG+tY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TSZAzPu8Fo4Wi/50DazkQgaVFLPVEdnMDL1bkcg2lhk=; b=Hxfj7r2joIXv/VtWysW0/fU/Y3
 iN0FVYzizy63PTU5obXwJyW5gJlfoE+/edpsasleMHqCVlp01PAMjYcFbMB7bnjJOwQYhTiXufIOj
 hG3/BY6xxLr4MuqFXPX/o6YH96nFCPSmWZUVZvFOg4tQQNsWdow8kRuiAX9+EIOI3laA=;
Received: from mail-ed1-f49.google.com ([209.85.208.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfiv8-000000004dZ-4BWa for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:19:46 +0000
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-6b7ddb99db4so4994a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 11:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797880776; x=1798485576; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TSZAzPu8Fo4Wi/50DazkQgaVFLPVEdnMDL1bkcg2lhk=;
 b=c+2ZzYEaOSx7qsmf+hKZI+LHBuFMv5Yz+ujLqPhjpzOcmKurtzQfeLO5J69UY/Ehxl
 m2SXC5S3cgD5GRkabrQaDQeJRUACZFG2I4OiHYIMlP9DCHexAxl3FX0P/L6Uo78FARz8
 leTW1blYCS3v8TTKBnUFG+5QUEhRS6mVaua3e8BR233lfh1NQaB3TArZWcRpK8dpu0UV
 J9NVxT2e39JX2zsc/liuy6eDXHuG7XihyeVZsAJpvlt15PymyC4HADTMHqRbzHd5Me6e
 my8WU5dwLGZlpfqwcXwbucxXjnl9ppIBmAqggRQArzCLFyT59CK25fBOlzaMdDQX3zl8
 Q8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797880776; x=1798485576;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TSZAzPu8Fo4Wi/50DazkQgaVFLPVEdnMDL1bkcg2lhk=;
 b=LPFmL685tMIiRfdRsrkffq30Cx+GbmUK1Bn81vLEe56Xql48HfXT6PeDDX/NPHtL0C
 BKUuTxVvH8K5pImZl/XTcvM+E4oEAN1uSIOPVnPtUFNj4GTXP6Y/Kg0bXW0TGGN+TNJP
 JVBvvh2BobOjq7nTEJUQgp/ZmT1mxzd+wEoykMbEmtd96Nag96IB9TG7vJ1WsfBqXfbt
 bTBizbPZLRUnL+u+AdWjWXNZHrthv5jEAl9D3V0KWhgtQice/0j/Ei/W+RMMfKt3MhY4
 w2KQT9kl9FeOnuQg90VUEFDtvJCsC6kMJilkfSao2wieZZwDUmLOkwm99yQe4a3xL67i
 4BCA==
X-Gm-Message-State: AB4q+uEamT8InPbXfxfM5Pw1pIReAY2BRXpZmx0yzyhY5Z1YNUQL58P/
 PoBSyy2YdWIeO1RqsjuLhIYfgeK8EfpL1yYJGwCo2SZ2w/3GA1TYb9dt+CckuFsPVD38WN8pQh+
 V5X0h5rJ8AaFBWs6Eq5mHEWiSR53xDkcujtXGI3FBYvr8U9Hlj6zR6wbKD5Q+TgwkguR/8fLmrk
 Ofavt7uA==
X-Gm-Gg: AZFdTZd87JajrwbzPf+Bj+ZsJiXn9APHEsiPI0xOyWgtDkT9QzOyuwZgcGEsLYcG6XC
 5yIUrj6ViLKEVXYuB9azwXlelgCMxfrNBwXwz54ul00CYFP1qajlfUKeGO0/5ZTdh/YYyeXmPiC
 jCFXC2UhlW9p3n8f7Mee5Tp7q6bMP3V8ApYrQBM5IVhNzHhq8ZC7TIyb7vUVJ4XjvwZKk+aUEhJ
 W31iIEaYEKWerBnfA1kFakWUAyAf4rQHPOJyjP1jx2LR1MZtqXfcwsYdsbWNvP1i3OIiUr1EPHE
 +Vavq1AdaxRuzb4Fmml9TFGPWDeiv77pTcrvygxEHFBGEP7uENjUg5+J4muAx8luauOnynvTE0O
 91bI7EJZ+jyAsZS87V1wmikYSsr9yDvnm00svZVOA/yaDe/UIPeZIBE17osMkxS7bxhroc+v98+
 PRQwWH/00biG1up4e7M+vi9623H5mTIjBEY0Z/7Ef/1Z/2y530h27Y7P2Hd2Kkjl50CzfSbKV+X
 8Om+6pOudp1fKZSzhVGcTgQA5QcLOOBp/Mmyj/GT/3IQI/wjR7dBO1dSL4ltgI7s2fCfaTPIW2B
 pLUIPilusCt/SZQJsNgvjEgPjBNg/ElurqUJR7zfFW/NZ0+EdrKft97a9P7xl5z3IfW2KMKzrE/
 MyzU+fDAlu4NgEonphodbSRcInH4uPU854MyWSyBbmkA1EX/iaOVBdJi1NapI5Q9y7w9sUk8WrP
 aUvm1PvUxKjCIjyAQFpyu6sDeVCQZQMrs3XTDftw==
X-Received: by 2002:a05:600c:474f:b0:4bd:993b:bc0d with SMTP id
 5b1f17b1804b1-4bdb257e0f8mr152515275e9.35.1797877065073; 
 Mon, 21 Dec 2026 10:17:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm19458462f8f.40.2026.12.21.10.17.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:17:44 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 18:17:43 +0000
To: Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 4b89fd839d097a9896fe5299cf0f296e00f855ac
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d2fe52ce0e0dbc10be118b59df2f265727cf5867-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfiv8-000000004dZ-4BWa
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5093816102054169016=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5093816102054169016==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+yeUnWA50cM="; charset=UTF-8

--+yeUnWA50cM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Hell=
o Arne Schwabe, Steffan Karger, 

I'd like you to reexamine a change=2E Ple=
ase visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
=

to look at the new patch set (#4)=2E

The following approvals got outdated=
 and were removed:
Code-Review-1 by Steffan Karger


Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Bind probe sockets like the conne=
ction socket

A remote whose connection binds locally (--local, --lport, --=
bind, or
the default without --client/--pull/--nobind) disabled probing for=
 the
whole list, since the probe would leave from a different source=2E

Bi=
nd each probe socket to the address and port the connection socket
will use=
, so the probe passes the same firewall and NAT=2E There is one
probe socke=
t per address family and local binding, and a reply only
counts on the sock=
et its probe left from=2E IPv6 ones are IPv6-only, so
they can share a port=
 with an IPv4 one=2E If a bind fails, those remotes
are not probed; the res=
t are=2E All are closed before the connection
socket binds=2E

link_socket_=
local_endpoint() takes the local address and port, with
--lport in a connec=
tion block taking precedence over the global one,
out of link_socket_init_p=
hase1(), so the probes use the same rule=2E

A reply that arrives after the=
 probe socket closed reaches the
connection socket bound to the same port, =
usually from another server
than the one being connected to=2E With --serve=
r-probe it is dropped
quietly before the source address check, until replie=
s are used to
continue the handshake=2E

Change-Id: I4dded6a840882d7753d71a=
bb399e7ee4b69a959c
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M do=
c/man-sections/client-options=2Erst
M src/openvpn/forward=2Ec
M src/openvpn=
/probe_client=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
5 files=
 changed, 297 insertions(+), 164 deletions(-)


  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/20/2420/4

diff --git a/doc/man-sec=
tions/client-options=2Erst b/doc/man-sections/client-options=2Erst
index bc=
f834c=2E=2Eee4a37f 100644
--- a/doc/man-sections/client-options=2Erst
+++ b=
/doc/man-sections/client-options=2Erst
@@ -614,13 +614,15 @@
   their confi=
gured order=2E A reply counts only if it comes from the address
   and port=
 the probe went to=2E
 
+  If the connection to a remote binds locally (``-=
-local``, ``--lport``,
+  ``--bind``, or the default without ``--client``, =
``--pull`` or
+  ``--nobind``), its probe is sent from the same address and=
 port=2E
+
   No remote is probed if any UDP remote uses control-channel wr=
apping
   (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which th=
e probe
-  does not support yet, or binds a local address (``--local``,
-  =
``--lport``, ``--bind``, or by default without ``--client``, ``--pull``
-  =
or ``--nobind``), nor with ``--ip-remote-hint``=2E
+  does not support yet,=
 nor with ``--ip-remote-hint``=2E
 
-  At most 32 addresses are probed; fur=
ther remotes are not=2E The probes go
+  At most 32 probes are sent; furthe=
r remotes are not probed=2E The probes go
   out 5 ms apart=2E Replies are =
collected until 50 ms after the first reply,
   or after the final probe if=
 that was sent later, so probing usually
   delays the first connection att=
empt by the time needed to resolve each
diff --git a/src/openvpn/forward=2E=
c b/src/openvpn/forward=2Ec
index fb2402b=2E=2E4b8f2c9 100644
--- a/src/ope=
nvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@@ -1054,6 +1054,18 @@
     =
msg(D_LINK_RW, "%s READ [%d] from %s: %s", proto2ascii(lsi->proto, lsi->af,=
 true),
         BLEN(&c->c2=2Ebuf), print_link_socket_actual(&c->c2=2Efrom=
, &gc), PROTO_DUMP(&c->c2=2Ebuf, &gc));
 
+    /* With --server-probe, a pr=
obe reply can come in after the probe socket
+     * closed, on a connectio=
n socket bound to the same port=2E Drop it before
+     * the source addres=
s check, as it usually comes from another server than
+     * the one we co=
nnect to=2E */
+    if (c->c2=2Ebuf=2Elen > 0 && c->options=2Eserver_probe =
&& proto_is_udp(lsi->proto)
+        && (*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SH=
IFT) =3D=3D P_CONTROL_V2)
+    {
+        msg(D_LOW, "server-probe: droppin=
g a late probe reply from %s",
+            print_link_socket_actual(&c->c2=
=2Efrom, &gc));
+        c->c2=2Ebuf=2Elen =3D 0;
+    }
+
     /*
      * =
Good, non-zero length packet received=2E
      * Commence multi-stage proce=
ssing of packet,
diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/pr=
obe_client=2Ec
index cf1fbc4=2E=2Eb489c70 100644
--- a/src/openvpn/probe_cl=
ient=2Ec
+++ b/src/openvpn/probe_client=2Ec
@@ -63,20 +63,30 @@
  * their c=
onfigured order behind the ones that answered=2E */
 #define PROBE_WAVE_MAX=
 32
 
-/* One probe socket per address family in use=2E */
-#define PROBE_A=
F_V4    0
-#define PROBE_AF_V6    1
-#define PROBE_AF_COUNT 2
-
 /* [opcode=
 | key_id] [client session id] [probe request TLV] */
 #define PROBE_PACKET=
_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
 
-/* One=
 probe, to an address and port=2E Connection entries that resolve to the
- =
* same address and port share it=2E */
+/* A probe socket, bound like the c=
onnection socket of its remotes=2E One per
+ * address family and local bin=
ding in use=2E */
+struct probe_socket
+{
+    socket_descriptor_t sd; /* S=
OCKET_UNDEFINED until opened, or if that failed */
+    int af;
+    bool b=
ind;              /* the connection socket binds locally */
+    const char=
 *local_host; /* --local, or NULL for any address */
+    const char *local=
_port;
+    struct addrinfo *bind_addr;
+    bool bind_addr_cached; /* owne=
d by the DNS cache, not to be freed */
+    bool used;             /* has a=
 probe; else all its remotes are beyond the wave */
+};
+
+/* One probe, to=
 an address and port from one probe socket=2E Connection entries
+ * that r=
esolve to the same address and port, bound alike, share it=2E */
 struct pr=
obe
 {
     struct openvpn_sockaddr dest;
     socklen_t destlen;
+    int =
sock; /* index into probe_run=2Esocks */
     bool sent;
     bool answered=
;
     uint64_t request_id; /* random, so a reply cannot be forged without =
having
@@ -86,10 +96,12 @@
 
 struct probe_run
 {
-    socket_descriptor_t =
sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    s=
truct probe_socket *socks;
+    int n_socks;
     struct probe *probes;
   =
  int n_probes;
     int pending; /* probes sent and not answered yet */
+ =
   int beyond;  /* entries not probed, as the wave was full */
     struct =
session_id client_sid;
     struct probe_request req;
     uint8_t packet[P=
ROBE_PACKET_LEN];
@@ -146,14 +158,6 @@
     return (a->tv_sec !=3D b->tv_se=
c) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
 }
 
-/* af is an=
 int so callers can pass addrinfo::ai_family without a narrowing
- * conver=
sion=2E */
-static int
-probe_af_index(int af)
-{
-    return (af =3D=3D AF=
_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
-}
-
 /* Can this entry be probed? Onl=
y a direct UDP remote can answer=2E CE_DISABLED
  * entries are skipped by =
next_connection_entry(), so probing them would rank a
  * remote we are nev=
er going to use=2E */
@@ -172,10 +176,10 @@
 static bool
 probe_send(struct=
 probe_run *run, struct probe *p)
 {
-    const socket_descriptor_t sd =3D =
run->sd[probe_af_index(p->dest=2Eaddr=2Esa=2Esa_family)];
+    const socket=
_descriptor_t sd =3D run->socks[p->sock]=2Esd;
     if (sd =3D=3D SOCKET_UN=
DEFINED)
     {
-        return false; /* family not probed, see probe_sock=
ets_open() */
+        return false; /* see probe_sockets_open() */
     }
=
 
     struct buffer probe;
@@ -207,55 +211,97 @@
     return true;
 }
 
-/=
* Return the index of the probe to addr, adding one if there is none yet, o=
r
- * -1 if the wave is full=2E */
+/* Return the index of the probe to add=
r from socket sock, adding one if there
+ * is none yet, or -1 if the wave =
is full=2E */
 static int
-probe_add(struct probe_run *run, const struct so=
ckaddr *addr, socklen_t addrlen)
+probe_add(struct probe_run *run, const st=
ruct sockaddr *addr, socklen_t addrlen, int sock)
 {
     struct openvpn_so=
ckaddr dest;
     CLEAR(dest);
     memcpy(&dest, addr, (size_t)addrlen);
 =
    for (int k =3D 0; k < run->n_probes; k++)
     {
-        if (addr_port=
_match(&run->probes[k]=2Edest, &dest))
+        if (run->probes[k]=2Esock =
=3D=3D sock && addr_port_match(&run->probes[k]=2Edest, &dest))
         {
 =
            return k;
         }
     }
     if (run->n_probes =3D=3D PROBE=
_WAVE_MAX)
     {
+        run->beyond++;
         return -1;
     }
-    r=
un->probes[run->n_probes] =3D (struct probe){ =2Edest =3D dest, =2Edestlen =
=3D addrlen };
+    run->probes[run->n_probes] =3D (struct probe){ =2Edest =
=3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock };
+    run->socks[sock]=
=2Eused =3D true;
     return run->n_probes++;
 }
 
-/* Open a probe socket=
 for each address family in use, with the socket options
- * of the connect=
ion socket=2E Returns the number of sockets opened=2E */
+/* Return the ind=
ex of the probe socket for family af, bound to local_host and
+ * local_por=
t if bind, adding one if there is none yet=2E Takes over bind_addr=2E */
 s=
tatic int
-probe_sockets_open(struct probe_run *run, const bool need[PROBE_=
AF_COUNT], const struct options *o)
+probe_socket_for(struct probe_run *run=
, int af, bool bind, const char *local_host,
+                 const char *=
local_port, struct addrinfo *bind_addr, bool bind_addr_cached)
 {
-    stat=
ic const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    for (=
int i =3D 0; i < run->n_socks; i++)
+    {
+        const struct probe_sock=
et *ps =3D &run->socks[i];
+        if (ps->af =3D=3D af && ps->bind =3D=3D=
 bind
+            && (ps->local_host =3D=3D local_host || string_defined_e=
qual(ps->local_host, local_host))
+            && (ps->local_port =3D=3D lo=
cal_port || string_defined_equal(ps->local_port, local_port)))
+        {
+=
            if (bind_addr && !bind_addr_cached)
+            {
+           =
     freeaddrinfo(bind_addr);
+            }
+            return i;
+      =
  }
+    }
+    run->socks[run->n_socks] =3D (struct probe_socket){ =2Esd =
=3D SOCKET_UNDEFINED,
+                                                    =
  =2Eaf =3D af,
+                                                      =2Eb=
ind =3D bind,
+                                                      =2Eloc=
al_host =3D local_host,
+                                                  =
    =2Elocal_port =3D local_port,
+                                        =
              =2Ebind_addr =3D bind_addr,
+                                =
                      =2Ebind_addr_cached =3D bind_addr_cached };
+    retu=
rn run->n_socks++;
+}
+
+/* Open the probe sockets that have a probe, with =
the connection socket's
+ * options=2E IPv6 ones are IPv6-only, so they can=
 share a port with an IPv4 one=2E
+ * Returns the number opened=2E */
+stat=
ic int
+probe_sockets_open(struct probe_run *run, const struct options *o)
=
+{
     const struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =
=2Esndbuf =3D o->sndbuf };
     int opened =3D 0;
 
-    for (int i =3D 0; =
i < PROBE_AF_COUNT; i++)
+    for (int i =3D 0; i < run->n_socks; i++)
    =
 {
-        if (!need[i])
+        struct probe_socket *ps =3D &run->socks[=
i];
+        if (!ps->used)
         {
             continue;
         }
- =
       run->sd[i] =3D create_socket_udp_configured((sa_family_t)families[i]=
, o->sockflags, &sbs,
-                                                  o-=
>mark, o->bind_dev, NULL, false, true);
-        if (run->sd[i] =3D=3D SOCK=
ET_UNDEFINED)
+
+        ps->sd =3D create_socket_udp_configured((sa_family=
_t)ps->af, o->sockflags, &sbs, o->mark,
+                                  =
            o->bind_dev, ps->bind_addr, ps->af =3D=3D AF_INET6, true);
+   =
     if (ps->sd =3D=3D SOCKET_UNDEFINED)
         {
-            msg(D_LOW,=
 "server-probe: no usable %s socket, not probing %s remotes",
-            =
    addr_family_name(families[i]), addr_family_name(families[i]));
+       =
     if (ps->bind)
+            {
+                msg(D_LOW, "server-probe=
: no usable %s socket bound to %s:%s, not probing its remotes",
+          =
          addr_family_name(ps->af), np(ps->local_host), np(ps->local_port))=
;
+            }
+            else
+            {
+                msg(D_LO=
W, "server-probe: no usable %s socket, not probing its remotes",
+         =
           addr_family_name(ps->af));
+            }
             continue;=

         }
         /* select() can report a datagram that is then dropped=
, e=2Eg=2E for a bad
          * checksum, so a blocking recvfrom() could w=
ait past the deadline=2E */
-        set_nonblock(run->sd[i]);
+        set=
_nonblock(ps->sd);
 #ifdef TARGET_ANDROID
         /* Keep the probes out o=
f the tunnel=2E Done before the wave is timed,
          * as the call wait=
s for the GUI=2E A local peer is not protected, so
@@ -263,9 +309,9 @@
    =
     for (int k =3D 0; k < run->n_probes; k++)
         {
             cons=
t struct sockaddr *sa =3D &run->probes[k]=2Edest=2Eaddr=2Esa;
-            =
if (probe_af_index(sa->sa_family) =3D=3D i && !addr_local(sa))
+           =
 if (run->probes[k]=2Esock =3D=3D i && !addr_local(sa))
             {
-   =
             protect_fd_nonlocal(run->sd[i], sa);
+                protect_=
fd_nonlocal(ps->sd, sa);
                 break;
             }
         }
=
@@ -278,20 +324,26 @@
 static void
 probe_sockets_close(struct probe_run *r=
un)
 {
-    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (int i =3D =
0; i < run->n_socks; i++)
     {
-        if (run->sd[i] !=3D SOCKET_UNDEFI=
NED)
+        struct probe_socket *ps =3D &run->socks[i];
+        if (ps->=
sd !=3D SOCKET_UNDEFINED)
         {
-            openvpn_close_socket(run-=
>sd[i]);
-            run->sd[i] =3D SOCKET_UNDEFINED;
+            openvpn=
_close_socket(ps->sd);
+            ps->sd =3D SOCKET_UNDEFINED;
         }=

+        if (ps->bind_addr && !ps->bind_addr_cached)
+        {
+         =
   freeaddrinfo(ps->bind_addr);
+        }
+        ps->bind_addr =3D NULL;=

     }
 }
 
-/* Record a received datagram if it answers one of our probes=
, from the address
- * and port that probe went to=2E */
+/* Record a datag=
ram received on socket sock if it answers one of our probes
+ * from that s=
ocket, from the address and port that probe went to=2E */
 static void
-pro=
be_handle_reply(struct probe_run *run, const uint8_t *data, int len,
+probe=
_handle_reply(struct probe_run *run, int sock, const uint8_t *data, int len=
,
                    const struct openvpn_sockaddr *from)
 {
     struct b=
uffer buf;
@@ -305,7 +357,8 @@
     for (int k =3D 0; k < run->n_probes; k+=
+)
     {
         struct probe *p =3D &run->probes[k];
-        if (p->sen=
t && !p->answered && probe_reply_answers(&reply, from, p->request_id, &p->d=
est))
+        if (p->sent && !p->answered && p->sock =3D=3D sock
+        =
    && probe_reply_answers(&reply, from, p->request_id, &p->dest))
        =
 {
             p->answered =3D true;
             p->reply =3D reply;
@@ -=
339,14 +392,15 @@
         fd_set readfds;
         FD_ZERO(&readfds);
    =
     socket_descriptor_t maxsd =3D 0;
-        for (int i =3D 0; i < PROBE_=
AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_socks; i++)
         {=

-            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+            const sock=
et_descriptor_t sd =3D run->socks[i]=2Esd;
+            if (sd !=3D SOCKET_=
UNDEFINED)
             {
-                openvpn_fd_set(run->sd[i], &read=
fds);
-                if (run->sd[i] > maxsd)
+                openvpn_fd_=
set(sd, &readfds);
+                if (sd > maxsd)
                 {
-   =
                 maxsd =3D run->sd[i];
+                    maxsd =3D sd;
 =
                }
             }
         }
@@ -360,9 +414,10 @@
          =
   return; /* deadline reached, or error */
         }
 
-        for (int =
i =3D 0; i < PROBE_AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_soc=
ks; i++)
         {
-            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || =
!openvpn_fd_isset(run->sd[i], &readfds))
+            const socket_descript=
or_t sd =3D run->socks[i]=2Esd;
+            if (sd =3D=3D SOCKET_UNDEFINED=
 || !openvpn_fd_isset(sd, &readfds))
             {
                 contin=
ue;
             }
@@ -373,11 +428,11 @@
             struct openvpn_sockad=
dr from;
             CLEAR(from);
             socklen_t fromlen =3D sizeo=
f(from);
-            int len =3D (int)recvfrom(run->sd[i], (char *)data, (=
int)sizeof(data), 0,
+            int len =3D (int)recvfrom(sd, (char *)dat=
a, (int)sizeof(data), 0,
                                     (struct socka=
ddr *)&from, &fromlen);
             if (len > 0 && len <=3D TLS_CHANNEL_BU=
F_SIZE)
             {
-                probe_handle_reply(run, data, len, =
&from);
+                probe_handle_reply(run, i, data, len, &from);
    =
         }
         }
     }
@@ -445,6 +500,137 @@
     memcpy(l->array, re=
ordered, sizeof(*l->array) * (size_t)l->len);
 }
 
+/* Is any probed remote=
 wrapped? The probes are not wrapped yet, and must not
+ * go out in plaint=
ext where the connection is wrapped=2E */
+static bool
+probe_any_wrapped(c=
onst struct connection_list *l)
+{
+    for (int i =3D 0; i < l->len; i++)
=
+    {
+        const struct connection_entry *ce =3D l->array[i];
+       =
 if (probe_eligible(ce) && (ce->tls_auth_file || ce->tls_crypt_file || ce->=
tls_crypt_v2_file))
+        {
+            msg(M_INFO, "server-probe: %s:%=
s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+                       =
 " not probing, using configured order",
+                ce->remote, ce->r=
emote_port);
+            return true;
+        }
+    }
+    return false;=

+}
+
+/* Resolve ce, and where it binds locally its local address, and add=
 its probe=2E
+ * Returns the probe's index, or -1 if ce is not probed=2E c=
e->af honours a
+ * udp4/udp6 remote, as the connection does=2E With --prer=
esolve the addresses
+ * are already in the cache=2E */
+static int
+probe_=
resolve_remote(struct context *c, const struct connection_entry *ce, struct=
 probe_run *run)
+{
+    const unsigned int flags =3D GETADDR_RESOLVE | GET=
ADDR_TRY_ONCE | GETADDR_DATAGRAM;
+    int af =3D ce->af;
+
+    /* Bind as=
 the connection socket will, so the probe passes the same
+     * firewall =
and NAT=2E A --local address also sets the remote's family=2E */
+    const=
 char *local_host =3D NULL, *local_port =3D NULL;
+    struct addrinfo *bin=
d_addr =3D NULL;
+    bool bind_cached =3D false;
+    if (ce->bind_local)
=
+    {
+        /* with several --local, bind like the first */
+        li=
nk_socket_local_endpoint(&c->options, ce, 0, &local_host, &local_port);
+  =
      const unsigned int bflags =3D flags | GETADDR_PASSIVE;
+        bind_=
cached =3D
+            get_cached_dns_entry(c->c1=2Edns_cache, local_host,=
 local_port, af, bflags, &bind_addr) =3D=3D 0;
+        if (!bind_cached
+ =
           && openvpn_getaddrinfo(bflags, local_host, local_port, 0, c->sig=
, af, &bind_addr) !=3D 0)
+        {
+            msg(D_LOW, "server-probe:=
 %s:%s: could not resolve local address %s:%s", ce->remote,
+              =
  ce->remote_port, np(local_host), np(local_port));
+            return -1;=

+        }
+        if (local_host)
+        {
+            af =3D bind_ad=
dr->ai_family;
+        }
+    }
+
+    struct addrinfo *ai =3D NULL;
+    =
const bool cached =3D
+        get_cached_dns_entry(c->c1=2Edns_cache, ce->=
remote, ce->remote_port, af, flags, &ai) =3D=3D 0;
+    if (!cached
+      =
  && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, af=
, &ai) !=3D 0 || !ai))
+    {
+        msg(M_INFO, "server-probe: %s:%s: co=
uld not resolve", ce->remote, ce->remote_port);
+        if (bind_addr && !=
bind_cached)
+        {
+            freeaddrinfo(bind_addr);
+        }
+ =
       return -1;
+    }
+
+    /* the first address, as getaddrinfo() orde=
red them */
+    int probe =3D -1;
+    if (ai->ai_family =3D=3D AF_INET ||=
 ai->ai_family =3D=3D AF_INET6)
+    {
+        const int sock =3D probe_so=
cket_for(run, ai->ai_family, ce->bind_local, local_host,
+                 =
                         local_port, bind_addr, bind_cached);
+        prob=
e =3D probe_add(run, ai->ai_addr, (socklen_t)ai->ai_addrlen, sock);
+    }
=
+    else if (bind_addr && !bind_cached)
+    {
+        freeaddrinfo(bind_=
addr);
+    }
+    if (!cached)
+    {
+        freeaddrinfo(ai);
+    }
+ =
   return probe;
+}
+
+/* Credit each entry with the outcome of its probe, =
probe_of[i] for entry i,
+ * and log it=2E Returns how many entries answere=
d; *probed is set to how many
+ * were probed=2E */
+static int
+probe_coll=
ect_results(const struct connection_list *l, const struct probe_run *run,
+=
                      const int *probe_of, struct probe_result *results, in=
t *probed)
+{
+    int responded =3D 0, unprobed =3D 0;
+    *probed =3D 0;=

+    for (int i =3D 0; i < l->len; i++)
+    {
+        const struct conne=
ction_entry *ce =3D l->array[i];
+        const struct probe *p =3D (probe_=
of[i] >=3D 0) ? &run->probes[probe_of[i]] : NULL;
+        if (!p)
+       =
 {
+            continue;
+        }
+        if (!p->sent)
+        {
+   =
         unprobed++;
+            continue;
+        }
+        (*probed)++=
;
+        if (p->answered)
+        {
+            results[i]=2Eresponded =
=3D true;
+            results[i]=2Ereply =3D p->reply;
+            respon=
ded++;
+            msg(D_LOW, "server-probe: %s:%s answered (priority %d, =
weight %d)", ce->remote,
+                ce->remote_port, p->reply=2Eprior=
ity, p->reply=2Eweight);
+        }
+        else
+        {
+            m=
sg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce->remote_port=
);
+        }
+    }
+    if (unprobed || run->beyond)
+    {
+        msg(=
D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or beyond =
%d probes)",
+            unprobed + run->beyond, PROBE_WAVE_MAX);
+    }
+=
    return responded;
+}
+
 void
 client_probe_and_order_remotes(struct con=
text *c)
 {
@@ -456,79 +642,26 @@
     {
         return;
     }
-
-    /* =
The probe sockets are not bound to a local address yet, so a remote whose
-=
     * connection socket is would be probed from a different source=2E The =
probes
-     * are not wrapped yet either, and must not go out in plaintext=
 where the
-     * connection is wrapped=2E */
-    for (int i =3D 0; i < l=
->len; i++)
+    if (probe_any_wrapped(l))
     {
-        const struct con=
nection_entry *ce =3D l->array[i];
-        if (!probe_eligible(ce))
-     =
   {
-            continue;
-        }
-        if (ce->bind_local)
-      =
  {
-            l->probed =3D true;
-            msg(M_INFO, "server-probe=
: %s:%s binds a local address (--local, --lport, --bind,"
-                =
        " or no --client/--pull/--nobind); not probing, using configured or=
der",
-                ce->remote, ce->remote_port);
-            return;
-=
        }
-        if (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_c=
rypt_v2_file)
-        {
-            l->probed =3D true;
-            msg(=
M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2=
;"
-                        " not probing, using configured order",
-      =
          ce->remote, ce->remote_port);
-            return;
-        }
+  =
      l->probed =3D true;
+        return;
     }
 
     struct gc_arena gc=
 =3D gc_new();
-    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED=
, SOCKET_UNDEFINED } };
+    struct probe_run run =3D { =2Esocks =3D gc_mal=
loc(sizeof(*run=2Esocks) * (size_t)l->len, true, &gc) };
     run=2Eprobes =
=3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l->len, true, &gc);
     int =
*probe_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l->len, false, &gc);
  =
   struct probe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l-=
>len, true, &gc);
 
-    /* Resolve every remote first, so only the address=
 families in use get a
-     * probe socket=2E ce->af honours a udp4/udp6 r=
emote, as the connection does=2E */
-    bool need_af[PROBE_AF_COUNT] =3D {=
 false, false };
-    int beyond =3D 0; /* entries not probed, as the wave =
is full */
+    /* Resolve every remote first, so only the probe sockets in=
 use get opened=2E */
     for (int i =3D 0; i < l->len; i++)
     {
      =
   results[i]=2Eindex =3D i;
         probe_of[i] =3D -1;
-
-        const =
struct connection_entry *ce =3D l->array[i];
-        if (!probe_eligible(c=
e) || c->sig->signal_received)
+        if (probe_eligible(l->array[i]) && =
!c->sig->signal_received)
         {
-            continue;
-        }
-   =
     /* with --preresolve the address is already in the cache */
-        c=
onst unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DA=
TAGRAM;
-        struct addrinfo *ai =3D NULL;
-        const bool cached =
=3D get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, ce->remote_port,
- =
                                                ce->af, flags, &ai)
-      =
                      =3D=3D 0;
-        if (!cached
-            && (openv=
pn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai) =
!=3D 0
-                || !ai))
-        {
-            msg(M_INFO, "serve=
r-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
-        =
    continue;
-        }
-        /* the first address, as getaddrinfo() or=
dered them */
-        if (ai->ai_family =3D=3D AF_INET || ai->ai_family =
=3D=3D AF_INET6)
-        {
-            probe_of[i] =3D probe_add(&run, ai=
->ai_addr, (socklen_t)ai->ai_addrlen);
-            need_af[probe_af_index(=
ai->ai_family)] |=3D probe_of[i] >=3D 0;
-            beyond +=3D probe_of[=
i] < 0;
-        }
-        if (!cached)
-        {
-            freeaddrin=
fo(ai);
+            probe_of[i] =3D probe_resolve_remote(c, l->array[i], &=
run);
         }
     }
 
@@ -544,13 +677,15 @@
 
     if (c->sig->signal_r=
eceived)
     {
+        probe_sockets_close(&run);
         gc_free(&gc);
=
         return; /* probe again after the restart */
     }
-    if (probe_=
sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    if (probe_sockets_o=
pen(&run, &c->options) =3D=3D 0)
     {
         l->probed =3D true;
      =
   msg(D_LOW, "server-probe: nothing to probe; using configured order");
+ =
       probe_sockets_close(&run);
         gc_free(&gc);
         return;
 =
    }
@@ -570,44 +705,10 @@
     }
     l->probed =3D true;
 
-    /* Credi=
t each entry with its probe's outcome and log it, while results[i]
-     * =
still maps to array[i]=2E */
-    int probed =3D 0, responded =3D 0, unprob=
ed =3D 0;
-    for (int i =3D 0; i < l->len; i++)
-    {
-        const str=
uct connection_entry *ce =3D l->array[i];
-        const struct probe *p =
=3D (probe_of[i] >=3D 0) ? &run=2Eprobes[probe_of[i]] : NULL;
-        if (=
!p)
-        {
-            continue;
-        }
-        if (!p->sent)
-  =
      {
-            unprobed++;
-            continue;
-        }
-       =
 probed++;
-        if (p->answered)
-        {
-            results[i]=2Er=
esponded =3D true;
-            results[i]=2Ereply =3D p->reply;
-         =
   responded++;
-            msg(D_LOW, "server-probe: %s:%s answered (prio=
rity %d, weight %d)", ce->remote,
-                ce->remote_port, p->repl=
y=2Epriority, p->reply=2Eweight);
-        }
-        else
-        {
-    =
        msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce->re=
mote_port);
-        }
-    }
-    if (unprobed || beyond)
-    {
-        =
msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or bey=
ond %d probes)",
-            unprobed + beyond, PROBE_WAVE_MAX);
-    }
-
=
     /* Rank best-first and reorder the connection list accordingly=2E With=
out a
      * round-trip time every responder is a candidate, so the margin=
 is moot=2E */
+    int probed;
+    const int responded =3D probe_collect_=
results(l, &run, probe_of, results, &probed);
     probe_rank_results(resul=
ts, l->len, -1, get_random);
     probe_apply_order(l, results, &gc);
 
dif=
f --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index e9f129f=2E=
=2E83bb9bc 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec=

@@ -1015,14 +1015,29 @@
 }
 
 void
+link_socket_local_endpoint(const struc=
t options *o, const struct connection_entry *ce,
+                         =
  int sock_index, const char **host, const char **port)
+{
+    *host =3D c=
e->local_list->array[sock_index]->local;
+    *port =3D ce->local_list->arr=
ay[sock_index]->port;
+
+    /* If --lport is specified in a client connect=
ion block,
+     * it takes precedence over the global setting=2E */
+    i=
f (o->mode =3D=3D MODE_POINT_TO_POINT && ce->local_port_defined)
+    {
+  =
      *port =3D ce->local_port;
+    }
+}
+
+void
 link_socket_init_phase1(=
struct context *c, int sock_index, int mode)
 {
     struct link_socket *so=
ck =3D c->c2=2Elink_sockets[sock_index];
     struct options *o =3D &c->opt=
ions;
     ASSERT(sock);
 
-    const char *host =3D o->ce=2Elocal_list->ar=
ray[sock_index]->local;
-    const char *port =3D o->ce=2Elocal_list->array=
[sock_index]->port;
+    const char *host, *port;
+    link_socket_local_en=
dpoint(o, &o->ce, sock_index, &host, &port);
     int proto =3D o->ce=2Eloc=
al_list->array[sock_index]->proto;
     const char *remote_host =3D o->ce=
=2Eremote;
     const char *remote_port =3D o->ce=2Eremote_port;
@@ -1032,1=
3 +1047,6 @@
         proto =3D o->ce=2Eproto;
     }
 
-    /* If --lport =
is specified in a client connection block,
-     * it takes precedence over=
 the global setting=2E */
-    if (o->mode =3D=3D MODE_POINT_TO_POINT && o-=
>ce=2Elocal_port_defined)
-    {
-        port =3D o->ce=2Elocal_port;
-   =
 }
-
     if (c->mode =3D=3D CM_CHILD_TCP || c->mode =3D=3D CM_CHILD_UDP)
 =
    {
         struct link_socket *tmp_sock =3D NULL;
diff --git a/src/open=
vpn/socket=2Eh b/src/openvpn/socket=2Eh
index 75f8191=2E=2Ee782805 100644
-=
-- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -363,6 +363,16 =
@@
 /*
  * Initialize link_socket object=2E
  */
+struct options;
+struct c=
onnection_entry;
+
+/**
+ * The local address and port that socket sock_ind=
ex of a connection to ce
+ * binds to, if ce->bind_local is set=2E The serv=
er probes bind alike=2E
+ */
+void link_socket_local_endpoint(const struct =
options *o, const struct connection_entry *ce,
+                           =
     int sock_index, const char **host, const char **port);
+
 void link_so=
cket_init_phase1(struct context *c, int sock_index, int mode);
 
 void link=
_socket_init_phase2(struct context *c, struct link_socket *sock);

-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a840882d7753d71ab=
b399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSet: 4
Gerrit-Owne=
r: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Em=
e>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>

--+yeUnWA50cM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Lev Stipakov =
<strong>uploaded patch set #4</strong> to this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a>=
</p><p>The following approvals got outdated and were removed:
Code-Review-1=
 by Steffan Karger</p><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">probe: Bind probe sockets like the conn=
ection socket<br><br>A remote whose connection binds locally (--local, --lp=
ort, --bind, or<br>the default without --client/--pull/--nobind) disabled p=
robing for the<br>whole list, since the probe would leave from a different =
source=2E<br><br>Bind each probe socket to the address and port the connect=
ion socket<br>will use, so the probe passes the same firewall and NAT=2E Th=
ere is one<br>probe socket per address family and local binding, and a repl=
y only<br>counts on the socket its probe left from=2E IPv6 ones are IPv6-on=
ly, so<br>they can share a port with an IPv4 one=2E If a bind fails, those =
remotes<br>are not probed; the rest are=2E All are closed before the connec=
tion<br>socket binds=2E<br><br>link_socket_local_endpoint() takes the local=
 address and port, with<br>--lport in a connection block taking precedence =
over the global one,<br>out of link_socket_init_phase1(), so the probes use=
 the same rule=2E<br><br>A reply that arrives after the probe socket closed=
 reaches the<br>connection socket bound to the same port, usually from anot=
her server<br>than the one being connected to=2E With --server-probe it is =
dropped<br>quietly before the source address check, until replies are used =
to<br>continue the handshake=2E<br><br>Change-Id: I4dded6a840882d7753d71abb=
399e7ee4b69a959c<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<b=
r>---<br>M doc/man-sections/client-options=2Erst<br>M src/openvpn/forward=
=2Ec<br>M src/openvpn/probe_client=2Ec<br>M src/openvpn/socket=2Ec<br>M src=
/openvpn/socket=2Eh<br>5 files changed, 297 insertions(+), 164 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/20/2420/4</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/client-op=
tions=2Erst b/doc/man-sections/client-options=2Erst</span><br><span>index b=
cf834c=2E=2Eee4a37f 100644</span><br><span>--- a/doc/man-sections/client-op=
tions=2Erst</span><br><span>+++ b/doc/man-sections/client-options=2Erst</sp=
an><br><span>@@ -614,13 +614,15 @@</span><br><span>   their configured orde=
r=2E A reply counts only if it comes from the address</span><br><span>   an=
d port the probe went to=2E</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+  If the connection to a remote binds locally (``=
--local``, ``--lport``,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  ``--bind``, or the default without ``--client``, ``--pull`` or</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--nobind``), its probe=
 is sent from the same address and port=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span>   No remote is probed if any UDP r=
emote uses control-channel wrapping</span><br><span>   (``--tls-auth``, ``-=
-tls-crypt`` or ``--tls-crypt-v2``), which the probe</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-  does not support yet, or binds a local ad=
dress (``--local``,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
``--lport``, ``--bind``, or by default without ``--client``, ``--pull``</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-  or ``--nobind``), nor w=
ith ``--ip-remote-hint``=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  does not support yet, nor with ``--ip-remote-hint``=2E</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  At most 32 a=
ddresses are probed; further remotes are not=2E The probes go</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  At most 32 probes are sent; fur=
ther remotes are not probed=2E The probes go</span><br><span>   out 5 ms ap=
art=2E Replies are collected until 50 ms after the first reply,</span><br><=
span>   or after the final probe if that was sent later, so probing usually=
</span><br><span>   delays the first connection attempt by the time needed =
to resolve each</span><br><span>diff --git a/src/openvpn/forward=2Ec b/src/=
openvpn/forward=2Ec</span><br><span>index fb2402b=2E=2E4b8f2c9 100644</span=
><br><span>--- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/openvpn/=
forward=2Ec</span><br><span>@@ -1054,6 +1054,18 @@</span><br><span>     msg=
(D_LINK_RW, &quot;%s READ [%d] from %s: %s&quot;, proto2ascii(lsi-&gt;proto=
, lsi-&gt;af, true),</span><br><span>         BLEN(&amp;c-&gt;c2=2Ebuf), pr=
int_link_socket_actual(&amp;c-&gt;c2=2Efrom, &amp;gc), PROTO_DUMP(&amp;c-&g=
t;c2=2Ebuf, &amp;gc));</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* With --server-probe, a probe reply can come in =
after the probe socket</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+     * closed, on a connection socket bound to the same port=2E Drop it =
before</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the so=
urce address check, as it usually comes from another server than</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+     * the one we connect to=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt=
;c2=2Ebuf=2Elen &gt; 0 &amp;&amp; c-&gt;options=2Eserver_probe &amp;&amp; p=
roto_is_udp(lsi-&gt;proto)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        &amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHI=
FT) =3D=3D P_CONTROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m=
sg(D_LOW, &quot;server-probe: dropping a late probe reply from %s&quot;,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            print_link=
_socket_actual(&amp;c-&gt;c2=2Efrom, &amp;gc));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        c-&gt;c2=2Ebuf=2Elen =3D 0;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span>     /*</span><br><span>    =
  * Good, non-zero length packet received=2E</span><br><span>      * Commen=
ce multi-stage processing of packet,</span><br><span>diff --git a/src/openv=
pn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>index cf=
1fbc4=2E=2Eb489c70 100644</span><br><span>--- a/src/openvpn/probe_client=2E=
c</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><br><span>@@ -63=
,20 +63,30 @@</span><br><span>  * their configured order behind the ones th=
at answered=2E */</span><br><span> #define PROBE_WAVE_MAX 32</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* One probe socke=
t per address family in use=2E */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#define PROBE_AF_V4    0</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#define PROBE_AF_V6    1</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#define PROBE_AF_COUNT 2</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span> /* [opcode | key_id] [client session=
 id] [probe request TLV] */</span><br><span> #define PROBE_PACKET_LEN (1 + =
SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* One probe, to an add=
ress and port=2E Connection entries that resolve to the</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * same address and port share it=2E */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A probe socket, bo=
und like the connection socket of its remotes=2E One per</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * address family and local binding in=
 use=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct pr=
obe_socket</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t sd;=
 /* SOCKET_UNDEFINED until opened, or if that failed */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    int af;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    bool bind;              /* the connection s=
ocket binds locally */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    const char *local_host; /* --local, or NULL for any address */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *local_por=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct addrin=
fo *bind_addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    b=
ool bind_addr_cached; /* owned by the DNS cache, not to be freed */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    bool used;             =
/* has a probe; else all its remotes are beyond the wave */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* One probe, to an address and port from one probe socket=2E Connectio=
n entries</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * that re=
solve to the same address and port, bound alike, share it=2E */</span><br><=
span> struct probe</span><br><span> {</span><br><span>     struct openvpn_s=
ockaddr dest;</span><br><span>     socklen_t destlen;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int sock; /* index into probe_run=2Es=
ocks */</span><br><span>     bool sent;</span><br><span>     bool answered;=
</span><br><span>     uint64_t request_id; /* random, so a reply cannot be =
forged without having</span><br><span>@@ -86,10 +96,12 @@</span><br><span> =
</span><br><span> struct probe_run</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    socket_descriptor_t sd[PROBE_AF_COUNT];=
 /* SOCKET_UNDEFINED if that AF is unavailable */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_socket *socks;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    int n_socks;</span><br><span>=
     struct probe *probes;</span><br><span>     int n_probes;</span><br><sp=
an>     int pending; /* probes sent and not answered yet */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    int beyond;  /* entries not pro=
bed, as the wave was full */</span><br><span>     struct session_id client_=
sid;</span><br><span>     struct probe_request req;</span><br><span>     ui=
nt8_t packet[PROBE_PACKET_LEN];</span><br><span>@@ -146,14 +158,6 @@</span>=
<br><span>     return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt;=
 b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span> }</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* af i=
s an int so callers can pass addrinfo::ai_family without a narrowing</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">- * conversion=2E */</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-probe_af_index(int af)</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Can this entry be pr=
obed? Only a direct UDP remote can answer=2E CE_DISABLED</span><br><span>  =
* entries are skipped by next_connection_entry(), so probing them would ran=
k a</span><br><span>  * remote we are never going to use=2E */</span><br><s=
pan>@@ -172,10 +176,10 @@</span><br><span> static bool</span><br><span> pro=
be_send(struct probe_run *run, struct probe *p)</span><br><span> {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    const socket_descriptor_t =
sd =3D run-&gt;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const socket_descrip=
tor_t sd =3D run-&gt;socks[p-&gt;sock]=2Esd;</span><br><span>     if (sd =
=3D=3D SOCKET_UNDEFINED)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        return false; /* family not probed, see p=
robe_sockets_open() */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        return false; /* see probe_sockets_open() */</span><br><span>   =
  }</span><br><span> </span><br><span>     struct buffer probe;</span><br><=
span>@@ -207,55 +211,97 @@</span><br><span>     return true;</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-/* Return the index of the probe to addr, adding one if there is none yet,=
 or</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * -1 if the wave =
is full=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ret=
urn the index of the probe to addr from socket sock, adding one if there</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * is none yet, or -1 =
if the wave is full=2E */</span><br><span> static int</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-probe_add(struct probe_run *run, const stru=
ct sockaddr *addr, socklen_t addrlen)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+probe_add(struct probe_run *run, const struct sockaddr *a=
ddr, socklen_t addrlen, int sock)</span><br><span> {</span><br><span>     s=
truct openvpn_sockaddr dest;</span><br><span>     CLEAR(dest);</span><br><s=
pan>     memcpy(&amp;dest, addr, (size_t)addrlen);</span><br><span>     for=
 (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span>     {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        if (addr_port_match(&=
amp;run-&gt;probes[k]=2Edest, &amp;dest))</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        if (run-&gt;probes[k]=2Esock =3D=3D sock &amp=
;&amp; addr_port_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</span><br=
><span>         {</span><br><span>             return k;</span><br><span>  =
       }</span><br><span>     }</span><br><span>     if (run-&gt;n_probes =
=3D=3D PROBE_WAVE_MAX)</span><br><span>     {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        run-&gt;beyond++;</span><br><span>       =
  return -1;</span><br><span>     }</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    run-&gt;probes[run-&gt;n_probes] =3D (struct probe){ =2Ed=
est =3D dest, =2Edestlen =3D addrlen };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    run-&gt;probes[run-&gt;n_probes] =3D (struct probe)=
{ =2Edest =3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    run-&gt;socks[sock]=2Eused =
=3D true;</span><br><span>     return run-&gt;n_probes++;</span><br><span> =
}</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/*=
 Open a probe socket for each address family in use, with the socket option=
s</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * of the connection=
 socket=2E Returns the number of sockets opened=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Return the index of the probe socket f=
or family af, bound to local_host and</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * local_port if bind, adding one if there is none yet=2E=
 Takes over bind_addr=2E */</span><br><span> static int</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-probe_sockets_open(struct probe_run *run,=
 const bool need[PROBE_AF_COUNT], const struct options *o)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+probe_socket_for(struct probe_run *r=
un, int af, bool bind, const char *local_host,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                 const char *local_port, struct =
addrinfo *bind_addr, bool bind_addr_cached)</span><br><span> {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    static const int families[PROB=
E_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        const struct probe_socket *ps =
=3D &amp;run-&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (ps-&gt;af =3D=3D af &amp;&amp; ps-&gt;bind =3D=3D bind</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp=
; (ps-&gt;local_host =3D=3D local_host || string_defined_equal(ps-&gt;local=
_host, local_host))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            &amp;&amp; (ps-&gt;local_port =3D=3D local_port || string_defin=
ed_equal(ps-&gt;local_port, local_port)))</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            if (bind_addr &amp;&amp; !bind_addr_cached)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                freeaddrinfo(bind=
_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return=
 i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    run-&gt;socks[run-&gt;n_socks] =3D (=
struct probe_socket){ =2Esd =3D SOCKET_UNDEFINED,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                                             =
         =2Eaf =3D af,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                                      =2Ebind =3D bind,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
                                  =2Elocal_host =3D local_host,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
                       =2Elocal_port =3D local_port,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
             =2Ebind_addr =3D bind_addr,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                                      =
=2Ebind_addr_cached =3D bind_addr_cached };</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    return run-&gt;n_socks++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Open the probe sockets that have a probe, with the connection socket&#39;s<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * options=2E IPv6 o=
nes are IPv6-only, so they can share a port with an IPv4 one=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * Returns the number opened=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(struct=
 probe_run *run, const struct options *o)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span>     const struct socket_buffer_siz=
e sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span=
><br><span>     int opened =3D 0;</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUNT=
; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        if (!need[i])</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        struct probe_socket *ps =
=3D &amp;run-&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!ps-&gt;used)</span><br><span>         {</span><br><span=
>             continue;</span><br><span>         }</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        run-&gt;sd[i] =3D create_socket_udp_co=
nfigured((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                                   =
               o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =3D=3D S=
OCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;sd =3D =
create_socket_udp_configured((sa_family_t)ps-&gt;af, o-&gt;sockflags, &amp;=
sbs, o-&gt;mark,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                                           o-&gt;bind_dev, ps-&gt;bind_addr=
, ps-&gt;af =3D=3D AF_INET6, true);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (ps-&gt;sd =3D=3D SOCKET_UNDEFINED)</span><br><s=
pan>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     msg(D_LOW, &quot;server-probe: no usable %s socket, not probing %s rem=
otes&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      addr_family_name(families[i]), addr_family_name(families[i]));</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            if (ps-&gt;bin=
d)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                msg(D_L=
OW, &quot;server-probe: no usable %s socket bound to %s:%s, not probing its=
 remotes&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                addr_family_name(ps-&gt;af), np(ps-&gt;local_host), np(ps-&=
gt;local_port));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ms=
g(D_LOW, &quot;server-probe: no usable %s socket, not probing its remotes&q=
uot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
      addr_family_name(ps-&gt;af));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            }</span><br><span>             continue;</span>=
<br><span>         }</span><br><span>         /* select() can report a data=
gram that is then dropped, e=2Eg=2E for a bad</span><br><span>          * c=
hecksum, so a blocking recvfrom() could wait past the deadline=2E */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        set_nonblock(run-&gt=
;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        set=
_nonblock(ps-&gt;sd);</span><br><span> #ifdef TARGET_ANDROID</span><br><spa=
n>         /* Keep the probes out of the tunnel=2E Done before the wave is =
timed,</span><br><span>          * as the call waits for the GUI=2E A local=
 peer is not protected, so</span><br><span>@@ -263,9 +309,9 @@</span><br><s=
pan>         for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><spa=
n>         {</span><br><span>             const struct sockaddr *sa =3D &am=
p;run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            if (probe_af_index(sa-&gt;sa_family) =3D=3D i=
 &amp;&amp; !addr_local(sa))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            if (run-&gt;probes[k]=2Esock =3D=3D i &amp;&amp; !addr=
_local(sa))</span><br><span>             {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                protect_fd_nonlocal(run-&gt;sd[i], sa)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                pr=
otect_fd_nonlocal(ps-&gt;sd, sa);</span><br><span>                 break;</=
span><br><span>             }</span><br><span>         }</span><br><span>@@=
 -278,20 +324,26 @@</span><br><span> static void</span><br><span> probe_soc=
kets_close(struct probe_run *run)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUNT=
; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] !=3D SOCKE=
T_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 struct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;sd !=3D SOCKET_UNDEFIN=
ED)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            openvpn_close_socket(run-&gt;sd[i]);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            run-&gt;sd[i] =3D SOCKET_UN=
DEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 openvpn_close_socket(ps-&gt;sd);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            ps-&gt;sd =3D SOCKET_UNDEFINED;</span><br><span> =
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (ps-&gt;bind_addr &amp;&amp; !ps-&gt;bind_addr_cached)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            freeaddrinfo(ps-&gt;bind_addr);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;bind_addr =3D NULL;<=
/span><br><span>     }</span><br><span> }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-/* Record a received datagram if it a=
nswers one of our probes, from the address</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * and port that probe went to=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Record a datagram received on sock=
et sock if it answers one of our probes</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * from that socket, from the address and port that pro=
be went to=2E */</span><br><span> static void</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-probe_handle_reply(struct probe_run *run, const uin=
t8_t *data, int len,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+probe_handle_reply(struct probe_run *run, int sock, const uint8_t *data, i=
nt len,</span><br><span>                    const struct openvpn_sockaddr *=
from)</span><br><span> {</span><br><span>     struct buffer buf;</span><br>=
<span>@@ -305,7 +357,8 @@</span><br><span>     for (int k =3D 0; k &lt; run=
-&gt;n_probes; k++)</span><br><span>     {</span><br><span>         struct =
probe *p =3D &amp;run-&gt;probes[k];</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp;=
 probe_reply_answers(&amp;reply, from, p-&gt;request_id, &amp;p-&gt;dest))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;se=
nt &amp;&amp; !p-&gt;answered &amp;&amp; p-&gt;sock =3D=3D sock</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; probe_re=
ply_answers(&amp;reply, from, p-&gt;request_id, &amp;p-&gt;dest))</span><br=
><span>         {</span><br><span>             p-&gt;answered =3D true;</sp=
an><br><span>             p-&gt;reply =3D reply;</span><br><span>@@ -339,14=
 +392,15 @@</span><br><span>         fd_set readfds;</span><br><span>      =
   FD_ZERO(&amp;readfds);</span><br><span>         socket_descriptor_t maxs=
d =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        for (=
int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        for (int i =3D 0; i &lt; run-&gt;n_socks; i++)=
</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            const socket_descriptor_=
t sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            if (sd !=3D SOCKET_UNDEFINED)</span><br><span>     =
        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                if (run-&gt;sd[i] &gt; maxsd)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                openvp=
n_fd_set(sd, &amp;readfds);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                if (sd &gt; maxsd)</span><br><span>                =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   =
 maxsd =3D run-&gt;sd[i];</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                    maxsd =3D sd;</span><br><span>                 }<=
/span><br><span>             }</span><br><span>         }</span><br><span>@=
@ -360,9 +414,10 @@</span><br><span>             return; /* deadline reache=
d, or error */</span><br><span>         }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        for (int i =3D 0; i &lt; PROB=
E_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>       =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (ru=
n-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run-&gt;sd[i], &am=
p;readfds))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    const socket_descriptor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            if (sd =3D=3D SOCKET_UN=
DEFINED || !openvpn_fd_isset(sd, &amp;readfds))</span><br><span>           =
  {</span><br><span>                 continue;</span><br><span>            =
 }</span><br><span>@@ -373,11 +428,11 @@</span><br><span>             struc=
t openvpn_sockaddr from;</span><br><span>             CLEAR(from);</span><b=
r><span>             socklen_t fromlen =3D sizeof(from);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            int len =3D (int)recvfrom(ru=
n-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            int len =3D (int)recvfrom(sd, (cha=
r *)data, (int)sizeof(data), 0,</span><br><span>                           =
          (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><span>    =
         if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span>=
<br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                probe_handle_reply(run, data, len, &amp;from);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                probe_handle_=
reply(run, i, data, len, &amp;from);</span><br><span>             }</span><=
br><span>         }</span><br><span>     }</span><br><span>@@ -445,6 +500,1=
37 @@</span><br><span>     memcpy(l-&gt;array, reordered, sizeof(*l-&gt;arr=
ay) * (size_t)l-&gt;len);</span><br><span> }</span><br><span> </span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/* Is any probed remote wrapped?=
 The probes are not wrapped yet, and must not</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * go out in plaintext where the connection is wr=
apped=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_any_wrappe=
d(const struct connection_list *l)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        const struct connection_entry *ce =3D l-&gt;array[i];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (probe_eligibl=
e(ce) &amp;&amp; (ce-&gt;tls_auth_file || ce-&gt;tls_crypt_file || ce-&gt;t=
ls_crypt_v2_file))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 msg(M_INFO, &quot;server-probe: %s:%s uses --tls-auth, --tls-crypt or --tl=
s-crypt-v2;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                      &quot; not probing, using configured order&quot;,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;=
remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            return true;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* Resolve ce, and where it binds locally its loc=
al address, and add its probe=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * Returns the probe&#39;s index, or -1 if ce is not probed=2E=
 ce-&gt;af honours a</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * udp4/udp6 remote, as the connection does=2E With --preresolve the addre=
sses</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * are already =
in the cache=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_reso=
lve_remote(struct context *c, const struct connection_entry *ce, struct pro=
be_run *run)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsigned int fl=
ags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    int af =3D ce-&gt;af;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* Bind as the connection socket will, so=
 the probe passes the same</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * firewall and NAT=2E A --local address also sets the remote&#3=
9;s family=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char *local_host =3D NULL, *local_port =3D NULL;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct addrinfo *bind_addr =3D NULL=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind_cach=
ed =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (ce-&gt;bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* wi=
th several --local, bind like the first */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        link_socket_local_endpoint(&amp;c-&gt;option=
s, ce, 0, &amp;local_host, &amp;local_port);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        const unsigned int bflags =3D flags | GETA=
DDR_PASSIVE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 bind_cached =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         get_cached_dns_entry(c-&gt;c1=2Edns_cache, local_host, local_port,=
 af, bflags, &amp;bind_addr) =3D=3D 0;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (!bind_cached</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            &amp;&amp; openvpn_getaddrinfo(bflags, =
local_host, local_port, 0, c-&gt;sig, af, &amp;bind_addr) !=3D 0)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-pro=
be: %s:%s: could not resolve local address %s:%s&quot;, ce-&gt;remote,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;r=
emote_port, np(local_host), np(local_port));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            return -1;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (local_host)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            af =3D bind_addr-&gt;ai_family;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct addrinfo *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    const bool cached =3D</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remo=
te, ce-&gt;remote_port, af, flags, &amp;ai) =3D=3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!cached</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        &amp;&amp; (openvpn_getaddrinfo(flags=
, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, af, &amp;ai) !=3D 0 || !=
ai))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO, &quot;ser=
ver-probe: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_por=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (bind=
_addr &amp;&amp; !bind_cached)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        return -1;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the first address, =
as getaddrinfo() ordered them */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    int probe =3D -1;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (ai-&gt;ai_family =3D=3D AF_INET || ai-&gt;ai_family =
=3D=3D AF_INET6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const int=
 sock =3D probe_socket_for(run, ai-&gt;ai_family, ce-&gt;bind_local, local_=
host,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
                            local_port, bind_addr, bind_cached);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        probe =3D probe_add(ru=
n, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen, sock);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    else if (bind_addr &amp;&amp; !bind_cached)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(bind_addr);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (!cached)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        freeaddrinfo(ai);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return probe;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* Credit each entry with t=
he outcome of its probe, probe_of[i] for entry i,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * and log it=2E Returns how many entries ans=
wered; *probed is set to how many</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * were probed=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+probe_collect_results(const struct connection_list *l, const struct p=
robe_run *run,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                 const int *probe_of, struct probe_result *results, int *pr=
obed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    int responded =3D 0, unprobe=
d =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *probed=
 =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int=
 i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       const struct connection_entry *ce =3D l-&gt;array[i];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        const struct probe *p =3D =
(probe_of[i] &gt;=3D 0) ? &amp;run-&gt;probes[probe_of[i]] : NULL;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (!p)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (!p-&gt;sent)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            unprobed++;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        (*probed)++;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (p-&gt;answered)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            results[i]=2Eresponded =3D true;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Ereply =3D=
 p-&gt;reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      responded++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weig=
ht %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;=
reply=2Eweight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;s=
erver-probe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (unprobed || run-&gt;beyond)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: =
%d remote(s) not probed (no usable socket, or beyond %d probes)&quot;,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            unprobed + r=
un-&gt;beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return responded;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
void</span><br><span> client_probe_and_order_remotes(struct context *c)</sp=
an><br><span> {</span><br><span>@@ -456,79 +642,26 @@</span><br><span>     =
{</span><br><span>         return;</span><br><span>     }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    /* The probe sockets are not bound to a local address ye=
t, so a remote whose</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
    * connection socket is would be probed from a different source=2E The p=
robes</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * are not w=
rapped yet either, and must not go out in plaintext where the</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-     * connection is wrapped=2E */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; =
i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (probe_any_wrapped(l))</span><br><span>     {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        const struct connection_entry *ce=
 =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       if (!probe_eligible(ce))</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (ce=
-&gt;bind_local)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            l-&gt=
;probed =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        msg(M_INFO, &quot;server-probe: %s:%s binds a local address (--loca=
l, --lport, --bind,&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                        &quot; or no --client/--pull/--nobind); not pro=
bing, using configured order&quot;,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                ce-&gt;remote, ce-&gt;remote_port);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            return;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (ce-&gt;tls_auth_file || ce-&gt;=
tls_crypt_file || ce-&gt;tls_crypt_v2_file)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            l-&gt;probed =3D true;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe: %s:%s us=
es --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                        &quot; not probing,=
 using configured order&quot;,</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                ce-&gt;remote, ce-&gt;remote_port);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-            return;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        l-&gt;probed =3D true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span>     =
}</span><br><span> </span><br><span>     struct gc_arena gc =3D gc_new();</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct probe_run ru=
n =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run run =3D { =2Es=
ocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt;len, true, &amp;gc)=
 };</span><br><span>     run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) *=
 (size_t)l-&gt;len, true, &amp;gc);</span><br><span>     int *probe_of =3D =
gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len, false, &amp;gc);</span><br=
><span>     struct probe_result *results =3D gc_malloc(sizeof(*results) * (=
size_t)l-&gt;len, true, &amp;gc);</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    /* Resolve every remote first, so only =
the address families in use get a</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-     * probe socket=2E ce-&gt;af honours a udp4/udp6 remote, as=
 the connection does=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    int beyond =3D 0; /* entries not =
probed, as the wave is full */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* Resolve every remote first, so only the probe sockets in =
use get opened=2E */</span><br><span>     for (int i =3D 0; i &lt; l-&gt;le=
n; i++)</span><br><span>     {</span><br><span>         results[i]=2Eindex =
=3D i;</span><br><span>         probe_of[i] =3D -1;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        const struct connection_entry *ce =3D l-&gt;array[i];</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!probe_eligi=
ble(ce) || c-&gt;sig-&gt;signal_received)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        if (probe_eligible(l-&gt;array[i]) &amp;&amp;=
 !c-&gt;sig-&gt;signal_received)</span><br><span>         {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            continue;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        /* with --preresolve the address is alrea=
dy in the cache */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETA=
DDR_DATAGRAM;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
struct addrinfo *ai =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        const bool cached =3D get_cached_dns_entry(c-&gt;c1=2Edns_c=
ache, ce-&gt;remote, ce-&gt;remote_port,</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                                                 ce-&gt;=
af, flags, &amp;ai)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
                          =3D=3D 0;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        if (!cached</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            &amp;&amp; (openvpn_getaddrinfo(flags, ce-&gt;remot=
e, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai) !=3D 0</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                || !ai))</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe=
: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        /* the first address, as getadd=
rinfo() ordered them */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        if (ai-&gt;ai_family =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF=
_INET6)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            probe_of[i] =
=3D probe_add(&amp;run, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            need_af[probe_=
af_index(ai-&gt;ai_family)] |=3D probe_of[i] &gt;=3D 0;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            beyond +=3D probe_of[i] &lt; =
0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        if (!cached)</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            freeaddrinfo(ai);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            probe_of[i] =3D probe=
_resolve_remote(c, l-&gt;array[i], &amp;run);</span><br><span>         }</s=
pan><br><span>     }</span><br><span> </span><br><span>@@ -544,13 +677,15 @=
@</span><br><span> </span><br><span>     if (c-&gt;sig-&gt;signal_received)=
</span><br><span>     {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        probe_sockets_close(&amp;run);</span><br><span>         gc_free=
(&amp;gc);</span><br><span>         return; /* probe again after the restar=
t */</span><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    if (probe_sockets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (probe=
_sockets_open(&amp;run, &amp;c-&gt;options) =3D=3D 0)</span><br><span>     =
{</span><br><span>         l-&gt;probed =3D true;</span><br><span>         =
msg(D_LOW, &quot;server-probe: nothing to probe; using configured order&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_s=
ockets_close(&amp;run);</span><br><span>         gc_free(&amp;gc);</span><b=
r><span>         return;</span><br><span>     }</span><br><span>@@ -570,44 =
+705,10 @@</span><br><span>     }</span><br><span>     l-&gt;probed =3D tru=
e;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   /* Credit each entry with its probe&#39;s outcome and log it, while resu=
lts[i]</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * still ma=
ps to array[i]=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   int probed =3D 0, responded =3D 0, unprobed =3D 0;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; l-&gt;len; i++=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        const struct connection_entr=
y *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        const struct probe *p =3D (probe_of[i] &gt;=3D 0) ? &amp;run=2E=
probes[probe_of[i]] : NULL;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        if (!p)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!p-&gt;sent)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            unprobed++;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        probed++;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        if (p-&gt;answered)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-            results[i]=2Eresponded =3D true;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            results[i]=2Ereply=
 =3D p-&gt;reply;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        responded++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weig=
ht %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;re=
ply=2Eweight);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        else</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-prob=
e: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    if (unprobed || beyond)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        msg(D_LOW, &quot;server-probe: %d remote(s) not probed (no u=
sable socket, or beyond %d probes)&quot;,</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            unprobed + beyond, PROBE_WAVE_MAX);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     /* Rank best-first an=
d reorder the connection list accordingly=2E Without a</span><br><span>    =
  * round-trip time every responder is a candidate, so the margin is moot=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int probe=
d;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int res=
ponded =3D probe_collect_results(l, &amp;run, probe_of, results, &amp;probe=
d);</span><br><span>     probe_rank_results(results, l-&gt;len, -1, get_ran=
dom);</span><br><span>     probe_apply_order(l, results, &amp;gc);</span><b=
r><span> </span><br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn=
/socket=2Ec</span><br><span>index e9f129f=2E=2E83bb9bc 100644</span><br><sp=
an>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2E=
c</span><br><span>@@ -1015,14 +1015,29 @@</span><br><span> }</span><br><spa=
n> </span><br><span> void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+link_socket_local_endpoint(const struct options *o, const struct conn=
ection_entry *ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                         int sock_index, const char **host, const char **po=
rt)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    *host =3D ce-&gt;local_list-&g=
t;array[sock_index]-&gt;local;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    *port =3D ce-&gt;local_list-&gt;array[sock_index]-&gt;port;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* If --lport is specified in a cli=
ent connection block,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * it takes precedence over the global setting=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;mode =3D=3D MODE_POINT=
_TO_POINT &amp;&amp; ce-&gt;local_port_defined)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        *port =3D ce-&gt;local_port;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span=
> link_socket_init_phase1(struct context *c, int sock_index, int mode)</spa=
n><br><span> {</span><br><span>     struct link_socket *sock =3D c-&gt;c2=
=2Elink_sockets[sock_index];</span><br><span>     struct options *o =3D &am=
p;c-&gt;options;</span><br><span>     ASSERT(sock);</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char *host =3D o-=
&gt;ce=2Elocal_list-&gt;array[sock_index]-&gt;local;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    const char *port =3D o-&gt;ce=2Elocal_l=
ist-&gt;array[sock_index]-&gt;port;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const char *host, *port;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    link_socket_local_endpoint(o, &amp;o-&gt;ce, s=
ock_index, &amp;host, &amp;port);</span><br><span>     int proto =3D o-&gt;=
ce=2Elocal_list-&gt;array[sock_index]-&gt;proto;</span><br><span>     const=
 char *remote_host =3D o-&gt;ce=2Eremote;</span><br><span>     const char *=
remote_port =3D o-&gt;ce=2Eremote_port;</span><br><span>@@ -1032,13 +1047,6=
 @@</span><br><span>         proto =3D o-&gt;ce=2Eproto;</span><br><span>  =
   }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    /* If --lport is specified in a client connection block,</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-     * it takes precedence over the=
 global setting=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    if (o-&gt;mode =3D=3D MODE_POINT_TO_POINT &amp;&amp; o-&gt;ce=2Elocal_p=
ort_defined)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        port =3D o-&gt;ce=
=2Elocal_port;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     i=
f (c-&gt;mode =3D=3D CM_CHILD_TCP || c-&gt;mode =3D=3D CM_CHILD_UDP)</span>=
<br><span>     {</span><br><span>         struct link_socket *tmp_sock =3D =
NULL;</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/soc=
ket=2Eh</span><br><span>index 75f8191=2E=2Ee782805 100644</span><br><span>-=
-- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</s=
pan><br><span>@@ -363,6 +363,16 @@</span><br><span> /*</span><br><span>  * =
Initialize link_socket object=2E</span><br><span>  */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+struct options;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+struct connection_entry;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * The local address and port that socket sock_index of a connection to ce<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * binds to, if ce-&=
gt;bind_local is set=2E The server probes bind alike=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+void link_socket_local_endpoint(const struct options *o=
, const struct connection_entry *ce,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                int sock_index, const char=
 **host, const char **port);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> void link_socket_init_phase1(struct context *c, =
int sock_index, int mode);</span><br><span> </span><br><span> void link_soc=
ket_init_phase2(struct context *c, struct link_socket *sock);</span><br></p=
re><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2420?usp=3Demail">change 2420</a>=2E To unsubscribe, or for help writing ma=
il filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Em=
ailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2E=
org/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"name" content=3D"View C=
hange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newp=
atchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2420 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Kar=
ger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@kar=
ger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--+yeUnWA50cM=--


--===============5093816102054169016==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5093816102054169016==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5093816102054169016==--

