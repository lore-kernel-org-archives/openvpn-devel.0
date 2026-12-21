Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB36260B1390
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kYk1SALI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=E9lj+CeC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JfGYDSiy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Dm3SVutt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=vlCLvsWJ6wteUKGI/s0fs4C4yaWUo/N8Ujh0SrdlZAI=; b=kYk1SALIfM9ATuhZ/qwPO7GOlL
	TubVXzPb+S7sVa5Oel3bPlL3HumX3JrSNSWuSxdGi1w2M2/hQnEq7Ib/k80DX1kL4QaMc4YID/y4c
	IREQEv4kZbHwhTkgHoVu3+BkKePrguLtMvVyYQp2LkHLMsIL7ji+/9lgy7HDsXkPFU4Y=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfhJn-000000002Hj-2AUz;
	Mon, 21 Dec 2026 17:37:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfhJk-000000002HQ-3Grz
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:37:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9xgwIIFbDP+/eMohoXcyL9x8IssczsP+5G/vPF4+gJc=; b=E9lj+CeC10x/TbfBBRyq7PcDXp
 nh7DHQEnqcgzYShGZwF5h16ed47N8VqvL2/xE5bz1pe26lDJJu4TdvWsqNHF6WCGkCxS0csZVLU4Q
 2cywy0XzVxbv1iTkOr9RY8siQkprdUq4FTTIhfWL4grYsYjDcIt/zTfauN5fyfkombOY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9xgwIIFbDP+/eMohoXcyL9x8IssczsP+5G/vPF4+gJc=; b=JfGYDSiyAvIsGzw09vB/HcA0v1
 kA9flStT6plmgjYhlDBuuMeU6hXB0TUNxNdy95w0nPIOKechmRzczF4IpPGOSNhj2bccJDk3wfqdE
 JK2Dni/7xJvhFLXr/Gzmb/uAvn3rr4gN5uLLOwSnZ+rtWYifp7MoBrp9277owwVVAS/8=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfhJi-000000000aK-0Qdo for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:37:00 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1117803f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 09:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797874611; x=1798479411; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9xgwIIFbDP+/eMohoXcyL9x8IssczsP+5G/vPF4+gJc=;
 b=Dm3SVuttVlMCoOcTXP6Sm8bS4m4/UIFvRtTEbNxcjj5uly6otpB6iUDusS0zw+/67M
 23nkKZ8QzQPtP6CXtJIJe4rhRh4Tt5Xjy7FqEw1/j8X8uqQhdkSBiL1HX26In/gjsZJ4
 zEkRlITI4S/glg95v+UwcCgTMJvsl1bv5lTQhI1Rn6hBf6hMYY40xUK+a50yahtD/YXO
 EAvZq61EgHQXjse0OL3ylzGoKu9Aidselx2kWUakR1bcw8yzHQWOSZfEZen29/FsH9Qi
 aJ48eFMM3HZ6d5H7V6i87UdBRO/d/i7xobsv4VwP+k7zn5wJq1CEYRjb4+EQItpZfgFe
 Sfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874611; x=1798479411;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9xgwIIFbDP+/eMohoXcyL9x8IssczsP+5G/vPF4+gJc=;
 b=Jgb2XdUSeSYroopH557RkwSsCvOCnrRd3gg+pPAAsPt6lyv59JxQOwiIOEzts6dv7t
 A/yB3vpp5hvNXIuCoVDwfHt2mwLk3OmHDz8ak8RmB92QzsXHTVjJlzCmCxW5zmXGchl+
 Wd4XgfOcwI2Z3z6p985enNDkO67bgO1oV62hGiIsF9amKpuXghwPLpdr1R7lWJbfTTdS
 p2emu3P9S/WySefSCj0SOqEC2NhxLxJArVu5c40z617Ah7DOvPiZACTY5jfDkCojW2g5
 joBoCSwhLRWg0CBt8HEVzSTY9fl+9QDtXr19UB/U/a8OQzUhiimtnX2XUcRk4NMR7lnP
 MAbQ==
X-Gm-Message-State: AB4q+uH9TnxAJhHEKlW72xAUyGiJIKxlDsVwQFxPYuxhZXQUXYSF6j07
 IBXQOMjg/ryFtgTupYDN6DW2PIviJskdjthLfW8SdJtViK607d+9R41A82gZBCCfpEU94gL3Nnh
 9LrW7s2l9HXVIU+aYX4DJbwEomtZ2GKUtJmE3CWjGFqKFEgjZVs6gTG+wwmEvOvn9Cj9+28owws
 OPsIr0JA==
X-Gm-Gg: AZFdTZfq+gopA3HjgiXjvcf3Dip83nyOdkZGmUumSgCEEolrD5vOFNyKNulQ6OhrMGb
 3MzhNH5Sjyv1xEk0pckz3cMYH7UpfdIde74myG1R8wxQf1dJJkmeqnl97/iDfSDXOgKqPRlp/Cn
 SLrrB1K3/qLJrLALjJstUWU3lmi0+Y5RZ/eIuqCzF2RBW/94fVvkTiCR+pKwoGCwERyozt8Whbd
 Mr3vEkP5VrEbAJqezJV/178Tg0hloxchGR9KUtYL24o16F31lNBdm08IatoG5sdUN4v+d1A9yDI
 tPly/tLLq2xRDZVm3wQHWVzsOoYafJp+rMwmCzY8Xe3YrGR5bxfQselajRC1ZRtQ0eF207ZIqzg
 Jwkpr9495rr7iWCQ9czIO0Cwkc6JanZw7XP1Jdxm3ipKYgE+AaPiZbzBWvrLX02UEiKCuieA8Rc
 VGpKYORyZIT7jnpukkCTcqyhhQQKLKMyCJ7D4cO/1cwli0XV3g7jQpzYsPBhiOi5i637RxUJfWn
 8h1RlT/UhIPckGjYmd/u9b7J5iMoCr5rt7TWS3NPeKlSuhfYOb+c9qXNyU5Jrcgpy7d3eS7PXru
 MkeRNisAzCbXuqyCy4eYpVCK+fbsuFChW4ngqN8yeH/IiRxNsnFsrGtO7CrpzjZa6VfG16If/KL
 O0EUyXFPE5R6pfGb5MQrIqTLvuj1XEZsgjnXsjEyP/mnZvrhqXVE259+F40pEn/TBoIRQReMS+P
 +gcNvzgZIKdQNm5Y7Qi+Lq95OlCkZo/0yfsVSf/g==
X-Received: by 2002:a05:600c:c16e:b0:4bd:c399:7769 with SMTP id
 5b1f17b1804b1-4bdc3997c32mr44210855e9.2.1797874611206; 
 Mon, 21 Dec 2026 09:36:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm234888195e9.13.2026.12.21.09.36.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:36:50 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 17:36:50 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie60058ab1f2036a2d277611c6718b061c97efa73
X-Gerrit-Change-Number: 2459
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2459?usp=email>
X-Gerrit-Commit: 45db130d5bd33ddc3b6b793d98f245e1d49bc838
References: <gerrit.1797874601000.Ie60058ab1f2036a2d277611c6718b061c97efa73@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkllNjAwNThhYjFmMjAzNmEyZDI3NzYxMWM2NzE4YjA2MWM5N2VmYTczQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aea581b0f4f90a61ac61dd571a92188118665d32-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhJi-000000000aK-0Qdo
Subject: [Openvpn-devel] [L] Change in openvpn[master]: socket: Clean up
 socket_recv_queue/socket_send_queue (Windows)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3918039495357513983=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3918039495357513983==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L1DFwXlj4F8="; charset=UTF-8

--L1DFwXlj4F8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2459?usp=3Demail

to review the following change=2E
=


Change subject: socket: Clean up socket_recv_queue/socket_send_queue (Win=
dows)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket:=
 Clean up socket_recv_queue/socket_send_queue (Windows)

- Add early return=
 to both to reduce indentation
- Remove unused maxsize parameter for recv_q=
ueue
- Make recv_queue static since it is only used in
  socket=2Ec
- Simpl=
ify ASSERT handling in recv_queue
- Fix format strings to not require casts=

- Fix various sign conversion warnings

Change-Id: Ie60058ab1f2036a2d27761=
1c6718b061c97efa73
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Eco=
m>
---
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
2 files changed, 1=
62 insertions(+), 167 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/59/2459/1

diff --git a/src/openvpn/socket=2E=
c b/src/openvpn/socket=2Ec
index c579788=2E=2E45f7a8f 100644
--- a/src/open=
vpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -2242,7 +2242,7 @@
 
 #ifdef=
 _WIN32
 
-static int
+static DWORD
 socket_get_last_error(const struct lin=
k_socket *sock)
 {
     if (socket_is_dco_win(sock))
@@ -2250,104 +2250,97 =
@@
         return GetLastError();
     }
 
-    return WSAGetLastError();
=
+    return (DWORD)WSAGetLastError();
 }
 
-int
-socket_recv_queue(struct l=
ink_socket *sock, int maxsize)
+static int
+socket_recv_queue(struct link_s=
ocket *sock)
 {
-    if (sock->reads=2Eiostate =3D=3D IOSTATE_INITIAL)
+   =
 WSABUF wsabuf[1];
+    int status =3D 0;
+
+    if (sock->reads=2Eiostate =
!=3D IOSTATE_INITIAL)
     {
-        WSABUF wsabuf[1];
-        int status=
;
+        return sock->reads=2Eiostate;
+    }
 
-        /* reset buf to =
its initial state */
-        if (proto_is_udp(sock->info=2Eproto))
-      =
  {
-            sock->reads=2Ebuf =3D sock->reads=2Ebuf_init;
-        }
-=
        else if (proto_is_tcp(sock->info=2Eproto))
-        {
-            =
sock->reads=2Ebuf =3D stream_buf_get_next(&sock->stream_buf);
-        }
- =
       else
-        {
-            ASSERT(0);
-        }
+    ASSERT(proto=
_is_udp(sock->info=2Eproto) || proto_is_tcp(sock->info=2Eproto));
 
-      =
  /* Win32 docs say it's okay to allocate the wsabuf on the stack */
-     =
   wsabuf[0]=2Ebuf =3D BSTR(&sock->reads=2Ebuf);
-        /* make sure maxs=
ize is sane */
-        ASSERT(maxsize <=3D BLEN(&sock->reads=2Ebuf));
-   =
     wsabuf[0]=2Elen =3D maxsize ? maxsize : BLEN(&sock->reads=2Ebuf);
+   =
 /* reset buf to its initial state */
+    if (proto_is_udp(sock->info=2Epr=
oto))
+    {
+        sock->reads=2Ebuf =3D sock->reads=2Ebuf_init;
+    }
=
+    else if (proto_is_tcp(sock->info=2Eproto))
+    {
+        sock->reads=
=2Ebuf =3D stream_buf_get_next(&sock->stream_buf);
+    }
 
-        /* the=
 overlapped read will signal this event on I/O completion */
-        ASSER=
T(ResetEvent(sock->reads=2Eoverlapped=2EhEvent));
-        sock->reads=2Efl=
ags =3D 0;
+    /* Win32 docs say it's okay to allocate the wsabuf on the s=
tack */
+    wsabuf[0]=2Ebuf =3D BSTR(&sock->reads=2Ebuf);
+    wsabuf[0]=
=2Elen =3D (unsigned long)BLEN(&sock->reads=2Ebuf);
 
-        if (socket_i=
s_dco_win(sock))
-        {
-            status =3D ReadFile((HANDLE)sock->=
sd, wsabuf[0]=2Ebuf, wsabuf[0]=2Elen, &sock->reads=2Esize,
-               =
               &sock->reads=2Eoverlapped);
-            /* Readfile status =
is inverted from WSARecv */
-            status =3D !status;
-        }
-  =
      else if (proto_is_udp(sock->info=2Eproto))
-        {
-            so=
ck->reads=2Eaddr_defined =3D true;
-            sock->reads=2Eaddrlen =3D s=
izeof(sock->reads=2Eaddr6);
-            status =3D WSARecvFrom(sock->sd, w=
sabuf, 1, &sock->reads=2Esize, &sock->reads=2Eflags,
-                     =
            (struct sockaddr *)&sock->reads=2Eaddr, &sock->reads=2Eaddrlen,=

-                                 &sock->reads=2Eoverlapped, NULL);
-     =
   }
-        else if (proto_is_tcp(sock->info=2Eproto))
-        {
-      =
      sock->reads=2Eaddr_defined =3D false;
-            status =3D WSARecv=
(sock->sd, wsabuf, 1, &sock->reads=2Esize, &sock->reads=2Eflags,
+    /* th=
e overlapped read will signal this event on I/O completion */
+    ASSERT(R=
esetEvent(sock->reads=2Eoverlapped=2EhEvent));
+    sock->reads=2Eflags =3D=
 0;
+
+    if (socket_is_dco_win(sock))
+    {
+        status =3D ReadFile=
((HANDLE)sock->sd, wsabuf[0]=2Ebuf, wsabuf[0]=2Elen, &sock->reads=2Esize,
+=
                          &sock->reads=2Eoverlapped);
+        /* Readfile =
status is inverted from WSARecv */
+        status =3D !status;
+    }
+   =
 else if (proto_is_udp(sock->info=2Eproto))
+    {
+        sock->reads=2Ea=
ddr_defined =3D true;
+        sock->reads=2Eaddrlen =3D sizeof(sock->reads=
=2Eaddr6);
+        status =3D WSARecvFrom(sock->sd, wsabuf, 1, &sock->read=
s=2Esize, &sock->reads=2Eflags,
+                             (struct socka=
ddr *)&sock->reads=2Eaddr, &sock->reads=2Eaddrlen,
                        =
      &sock->reads=2Eoverlapped, NULL);
-        }
-        else
-        {=

-            status =3D 0;
-            ASSERT(0);
-        }
+    }
+    =
else if (proto_is_tcp(sock->info=2Eproto))
+    {
+        sock->reads=2Ead=
dr_defined =3D false;
+        status =3D WSARecv(sock->sd, wsabuf, 1, &soc=
k->reads=2Esize, &sock->reads=2Eflags,
+                         &sock->rea=
ds=2Eoverlapped, NULL);
+    }
 
-        if (!status) /* operation complet=
ed immediately? */
+    if (!status) /* operation completed immediately? */=

+    {
+        /* FIXME: won't do anything when sock->info=2Eaf =3D=3D AF=
_UNSPEC */
+        int af_len =3D af_addr_size(sock->info=2Eaf);
+        =
if (sock->reads=2Eaddr_defined && af_len && sock->reads=2Eaddrlen !=3D af_l=
en)
         {
-            /* FIXME: won't do anything when sock->info=2Ea=
f =3D=3D AF_UNSPEC */
-            int af_len =3D af_addr_size(sock->info=
=2Eaf);
-            if (sock->reads=2Eaddr_defined && af_len && sock->read=
s=2Eaddrlen !=3D af_len)
-            {
-                bad_address_length=
(sock->reads=2Eaddrlen, af_len);
-            }
-            sock->reads=2E=
iostate =3D IOSTATE_IMMEDIATE_RETURN;
+            bad_address_length(sock-=
>reads=2Eaddrlen, af_len);
+        }
+        sock->reads=2Eiostate =3D IO=
STATE_IMMEDIATE_RETURN;
 
-            /* since we got an immediate return,=
 we must signal the event object ourselves */
+        /* since we got an i=
mmediate return, we must signal the event object ourselves */
+        ASSE=
RT(SetEvent(sock->reads=2Eoverlapped=2EhEvent));
+        sock->reads=2Esta=
tus =3D 0;
+
+        dmsg(D_WIN32_IO, "WIN32 I/O: Socket Receive immediate=
 return [%lu,%lu]",
+             wsabuf[0]=2Elen, sock->reads=2Esize);
+  =
  }
+    else
+    {
+        DWORD socket_status =3D socket_get_last_error=
(sock);
+        if (socket_status =3D=3D WSA_IO_PENDING) /* operation queu=
ed? */
+        {
+            sock->reads=2Eiostate =3D IOSTATE_QUEUED;
+ =
           sock->reads=2Estatus =3D socket_status;
+            dmsg(D_WIN3=
2_IO, "WIN32 I/O: Socket Receive queued [%lu]", wsabuf[0]=2Elen);
+        =
}
+        else /* error occurred */
+        {
+            struct gc_aren=
a gc =3D gc_new();
             ASSERT(SetEvent(sock->reads=2Eoverlapped=2E=
hEvent));
-            sock->reads=2Estatus =3D 0;
-
-            dmsg(D_WI=
N32_IO, "WIN32 I/O: Socket Receive immediate return [%d,%d]",
-            =
     (int)wsabuf[0]=2Elen, (int)sock->reads=2Esize);
-        }
-        el=
se
-        {
-            status =3D socket_get_last_error(sock);
-       =
     if (status =3D=3D WSA_IO_PENDING) /* operation queued? */
-           =
 {
-                sock->reads=2Eiostate =3D IOSTATE_QUEUED;
-            =
    sock->reads=2Estatus =3D status;
-                dmsg(D_WIN32_IO, "WIN=
32 I/O: Socket Receive queued [%d]", (int)wsabuf[0]=2Elen);
-            }
=
-            else /* error occurred */
-            {
-                stru=
ct gc_arena gc =3D gc_new();
-                ASSERT(SetEvent(sock->reads=
=2Eoverlapped=2EhEvent));
-                sock->reads=2Eiostate =3D IOSTAT=
E_IMMEDIATE_RETURN;
-                sock->reads=2Estatus =3D status;
-    =
            dmsg(D_WIN32_IO, "WIN32 I/O: Socket Receive error [%d]: %s", (i=
nt)wsabuf[0]=2Elen,
-                     strerror_win32(status, &gc));
-  =
              gc_free(&gc);
-            }
+            sock->reads=2Eiosta=
te =3D IOSTATE_IMMEDIATE_RETURN;
+            sock->reads=2Estatus =3D sock=
et_status;
+            dmsg(D_WIN32_IO, "WIN32 I/O: Socket Receive error [=
%lu]: %s", wsabuf[0]=2Elen,
+                 strerror_win32(socket_status,=
 &gc));
+            gc_free(&gc);
         }
     }
     return sock->read=
s=2Eiostate;
@@ -2356,99 +2349,103 @@
 int
 socket_send_queue(struct link_s=
ocket *sock, const struct buffer *buf, const struct link_socket_actual *to)=

 {
-    if (sock->writes=2Eiostate =3D=3D IOSTATE_INITIAL)
+    WSABUF wsa=
buf[1];
+    int status;
+
+    if (sock->writes=2Eiostate !=3D IOSTATE_INI=
TIAL)
     {
-        WSABUF wsabuf[1];
-        int status;
+        retur=
n sock->writes=2Eiostate;
+    }
 
-        /* make a private copy of buf *=
/
-        sock->writes=2Ebuf =3D sock->writes=2Ebuf_init;
-        sock->w=
rites=2Ebuf=2Elen =3D 0;
-        ASSERT(buf_copy(&sock->writes=2Ebuf, buf)=
);
+    /* make a private copy of buf */
+    sock->writes=2Ebuf =3D sock->=
writes=2Ebuf_init;
+    sock->writes=2Ebuf=2Elen =3D 0;
+    ASSERT(buf_cop=
y(&sock->writes=2Ebuf, buf));
 
-        /* Win32 docs say it's okay to all=
ocate the wsabuf on the stack */
-        wsabuf[0]=2Ebuf =3D BSTR(&sock->w=
rites=2Ebuf);
-        wsabuf[0]=2Elen =3D BLEN(&sock->writes=2Ebuf);
+    =
/* Win32 docs say it's okay to allocate the wsabuf on the stack */
+    wsa=
buf[0]=2Ebuf =3D BSTR(&sock->writes=2Ebuf);
+    wsabuf[0]=2Elen =3D (unsig=
ned long)BLEN(&sock->writes=2Ebuf);
 
-        /* the overlapped write will=
 signal this event on I/O completion */
-        ASSERT(ResetEvent(sock->wr=
ites=2Eoverlapped=2EhEvent));
-        sock->writes=2Eflags =3D 0;
+    /* =
the overlapped write will signal this event on I/O completion */
+    ASSER=
T(ResetEvent(sock->writes=2Eoverlapped=2EhEvent));
+    sock->writes=2Eflag=
s =3D 0;
 
-        if (socket_is_dco_win(sock))
+    if (socket_is_dco_win=
(sock))
+    {
+        status =3D WriteFile((HANDLE)sock->sd, wsabuf[0]=2E=
buf, wsabuf[0]=2Elen, &sock->writes=2Esize,
+                           &so=
ck->writes=2Eoverlapped);
+
+        /* WriteFile status is inverted from W=
SASendTo */
+        status =3D !status;
+    }
+    else if (proto_is_udp(=
sock->info=2Eproto))
+    {
+        /* set destination address for UDP wri=
tes */
+        sock->writes=2Eaddr_defined =3D true;
+        if (to->dest=
=2Eaddr=2Esa=2Esa_family =3D=3D AF_INET6)
         {
-            status =
=3D WriteFile((HANDLE)sock->sd, wsabuf[0]=2Ebuf, wsabuf[0]=2Elen, &sock->wr=
ites=2Esize,
-                               &sock->writes=2Eoverlapped);
-=

-            /* WriteFile status is inverted from WSASendTo */
-          =
  status =3D !status;
-        }
-        else if (proto_is_udp(sock->info=
=2Eproto))
-        {
-            /* set destination address for UDP write=
s */
-            sock->writes=2Eaddr_defined =3D true;
-            if (to=
->dest=2Eaddr=2Esa=2Esa_family =3D=3D AF_INET6)
-            {
-           =
     sock->writes=2Eaddr6 =3D to->dest=2Eaddr=2Ein6;
-                sock-=
>writes=2Eaddrlen =3D sizeof(sock->writes=2Eaddr6);
-            }
-       =
     else
-            {
-                sock->writes=2Eaddr =3D to->dest=
=2Eaddr=2Ein4;
-                sock->writes=2Eaddrlen =3D sizeof(sock->wri=
tes=2Eaddr);
-            }
-
-            status =3D WSASendTo(sock->sd, w=
sabuf, 1, &sock->writes=2Esize, sock->writes=2Eflags,
-                    =
           (struct sockaddr *)&sock->writes=2Eaddr, sock->writes=2Eaddrlen,=

-                               &sock->writes=2Eoverlapped, NULL);
-      =
  }
-        else if (proto_is_tcp(sock->info=2Eproto))
-        {
-       =
     /* destination address for TCP writes was established on connection in=
itiation */
-            sock->writes=2Eaddr_defined =3D false;
-
-        =
    status =3D WSASend(sock->sd, wsabuf, 1, &sock->writes=2Esize, sock->wri=
tes=2Eflags,
-                             &sock->writes=2Eoverlapped, NULL=
);
+            sock->writes=2Eaddr6 =3D to->dest=2Eaddr=2Ein6;
+          =
  sock->writes=2Eaddrlen =3D sizeof(sock->writes=2Eaddr6);
         }
     =
    else
         {
-            status =3D 0;
-            ASSERT(0);
+   =
         sock->writes=2Eaddr =3D to->dest=2Eaddr=2Ein4;
+            sock->=
writes=2Eaddrlen =3D sizeof(sock->writes=2Eaddr);
         }
 
-        if =
(!status) /* operation completed immediately? */
-        {
-            so=
ck->writes=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;
+        status =3D WSAS=
endTo(sock->sd, wsabuf, 1, &sock->writes=2Esize, sock->writes=2Eflags,
+   =
                        (struct sockaddr *)&sock->writes=2Eaddr, sock->writ=
es=2Eaddrlen,
+                           &sock->writes=2Eoverlapped, NULL)=
;
+    }
+    else if (proto_is_tcp(sock->info=2Eproto))
+    {
+        /*=
 destination address for TCP writes was established on connection initiatio=
n */
+        sock->writes=2Eaddr_defined =3D false;
 
-            /* sinc=
e we got an immediate return, we must signal the event object ourselves */
=
+        status =3D WSASend(sock->sd, wsabuf, 1, &sock->writes=2Esize, sock=
->writes=2Eflags,
+                         &sock->writes=2Eoverlapped, NUL=
L);
+    }
+    else
+    {
+        status =3D 0;
+        ASSERT(0);
+   =
 }
+
+    if (!status) /* operation completed immediately? */
+    {
+     =
   sock->writes=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;
+
+        /* since=
 we got an immediate return, we must signal the event object ourselves */
+=
        ASSERT(SetEvent(sock->writes=2Eoverlapped=2EhEvent));
+
+        so=
ck->writes=2Estatus =3D 0;
+
+        dmsg(D_WIN32_IO, "WIN32 I/O: Socket S=
end immediate return [%lu,%lu]", wsabuf[0]=2Elen,
+             sock->write=
s=2Esize);
+    }
+    else
+    {
+        DWORD socket_status =3D socket_=
get_last_error(sock);
+        /* operation queued?
+         * Note: both =
status codes have the same value
+         */
+        if (socket_status =
=3D=3D WSA_IO_PENDING || socket_status =3D=3D ERROR_IO_PENDING)
+        {
=
+            sock->writes=2Eiostate =3D IOSTATE_QUEUED;
+            sock->=
writes=2Estatus =3D socket_status;
+            dmsg(D_WIN32_IO, "WIN32 I/O=
: Socket Send queued [%lu]", wsabuf[0]=2Elen);
+        }
+        else /* =
error occurred */
+        {
+            struct gc_arena gc =3D gc_new();
=
             ASSERT(SetEvent(sock->writes=2Eoverlapped=2EhEvent));
+       =
     sock->writes=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;
+            sock=
->writes=2Estatus =3D socket_status;
 
-            sock->writes=2Estatus =
=3D 0;
+            dmsg(D_WIN32_IO, "WIN32 I/O: Socket Send error [%lu]: %=
s", wsabuf[0]=2Elen,
+                 strerror_win32(socket_status, &gc));=

 
-            dmsg(D_WIN32_IO, "WIN32 I/O: Socket Send immediate return [=
%d,%d]", (int)wsabuf[0]=2Elen,
-                 (int)sock->writes=2Esize);=

-        }
-        else
-        {
-            status =3D socket_get_las=
t_error(sock);
-            /* both status code have the identical value */=

-            if (status =3D=3D WSA_IO_PENDING || status =3D=3D ERROR_IO_PE=
NDING) /* operation queued? */
-            {
-                sock->writes=
=2Eiostate =3D IOSTATE_QUEUED;
-                sock->writes=2Estatus =3D s=
tatus;
-                dmsg(D_WIN32_IO, "WIN32 I/O: Socket Send queued [%d=
]", (int)wsabuf[0]=2Elen);
-            }
-            else /* error occurr=
ed */
-            {
-                struct gc_arena gc =3D gc_new();
-   =
             ASSERT(SetEvent(sock->writes=2Eoverlapped=2EhEvent));
-       =
         sock->writes=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;
-            =
    sock->writes=2Estatus =3D status;
-
-                dmsg(D_WIN32_IO, "=
WIN32 I/O: Socket Send error [%d]: %s", (int)wsabuf[0]=2Elen,
-            =
         strerror_win32(status, &gc));
-
-                gc_free(&gc);
-  =
          }
+            gc_free(&gc);
         }
     }
     return sock->=
writes=2Eiostate;
@@ -2646,7 +2643,7 @@
 #ifdef _WIN32
         if (rwflags=
 & EVENT_READ)
         {
-            socket_recv_queue(s, 0);
+          =
  socket_recv_queue(s);
         }
 #endif
 
diff --git a/src/openvpn/socke=
t=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E294efb7 100644
--- a/src/=
openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -255,8 +255,6 @@
 
 #def=
ine openvpn_close_socket(s) closesocket(s)
 
-int socket_recv_queue(struct =
link_socket *sock, int maxsize);
-
 int socket_send_queue(struct link_socke=
t *sock, const struct buffer *buf,
                       const struct link=
_socket_actual *to);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2459?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: Ie60058ab1f2036a2d277611c6718b061c97efa73
Gerrit-Change-Number: 2459
=
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>

--L1DFwXlj4F8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2459?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">socket: Clean up socket_recv_queue/socket_send_queue (Wind=
ows)<br><br>- Add early return to both to reduce indentation<br>- Remove un=
used maxsize parameter for recv_queue<br>- Make recv_queue static since it =
is only used in<br>  socket=2Ec<br>- Simplify ASSERT handling in recv_queue=
<br>- Fix format strings to not require casts<br>- Fix various sign convers=
ion warnings<br><br>Change-Id: Ie60058ab1f2036a2d277611c6718b061c97efa73<br=
>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br=
>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>2 files changed, 1=
62 insertions(+), 167 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/59/2459/1</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>ind=
ex c579788=2E=2E45f7a8f 100644</span><br><span>--- a/src/openvpn/socket=2Ec=
</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -2242,7 +2=
242,7 @@</span><br><span> </span><br><span> #ifdef _WIN32</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static DWORD</span><br><span> =
socket_get_last_error(const struct link_socket *sock)</span><br><span> {</s=
pan><br><span>     if (socket_is_dco_win(sock))</span><br><span>@@ -2250,10=
4 +2250,97 @@</span><br><span>         return GetLastError();</span><br><sp=
an>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    return WSAGetLastError();</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return (DWORD)WSAGetLastError();</span><br><span> }</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-int</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-socket_recv_queue(struct =
link_socket *sock, int maxsize)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+socket_recv_queue(struct link_socket *sock)</span><br><span> {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    if (sock-&gt;reads=2Eiostat=
e =3D=3D IOSTATE_INITIAL)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    WSABUF wsabuf[1];</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    int status =3D 0;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (s=
ock-&gt;reads=2Eiostate !=3D IOSTATE_INITIAL)</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        WSABUF wsabuf[1];</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        int status;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        return sock-&gt;=
reads=2Eiostate;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       /* reset buf to its initial state */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        if (proto_is_udp(sock-&gt;info=2Eproto))</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            sock-&gt;reads=2Ebuf =3D s=
ock-&gt;reads=2Ebuf_init;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
else if (proto_is_tcp(sock-&gt;info=2Eproto))</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            sock-&gt;reads=2Ebuf =3D stream_buf_get_next(&amp;s=
ock-&gt;stream_buf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        else<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            ASSERT(0);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ASSERT(proto_is_udp(sock-&gt;info=2Ep=
roto) || proto_is_tcp(sock-&gt;info=2Eproto));</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        /* Win32 docs say it&#39=
;s okay to allocate the wsabuf on the stack */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        wsabuf[0]=2Ebuf =3D BSTR(&amp;sock-&gt;rea=
ds=2Ebuf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* =
make sure maxsize is sane */</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        ASSERT(maxsize &lt;=3D BLEN(&amp;sock-&gt;reads=2Ebuf));</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        wsabuf[0]=2Elen =
=3D maxsize ? maxsize : BLEN(&amp;sock-&gt;reads=2Ebuf);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* reset buf to its initial state =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (proto_is_=
udp(sock-&gt;info=2Eproto))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  sock-&gt;reads=2Ebuf =3D sock-&gt;reads=2Ebuf_init;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    else if (proto_is_tcp(sock-&gt;info=2Eproto))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;reads=2Ebuf =3D stream=
_buf_get_next(&amp;sock-&gt;stream_buf);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        /* the overlapped read will signal this even=
t on I/O completion */</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        ASSERT(ResetEvent(sock-&gt;reads=2Eoverlapped=2EhEvent));</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        sock-&gt;reads=2Eflags=
 =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Win32=
 docs say it&#39;s okay to allocate the wsabuf on the stack */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    wsabuf[0]=2Ebuf =3D BSTR(&am=
p;sock-&gt;reads=2Ebuf);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    wsabuf[0]=2Elen =3D (unsigned long)BLEN(&amp;sock-&gt;reads=2Ebuf)=
;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      if (socket_is_dco_win(sock))</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            status =3D ReadFile((HANDLE)sock-&gt;sd, wsabuf[0]=2Ebuf, wsab=
uf[0]=2Elen, &amp;sock-&gt;reads=2Esize,</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                              &amp;sock-&gt;reads=2Eover=
lapped);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            /=
* Readfile status is inverted from WSARecv */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            status =3D !status;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        else if (proto_is_udp(sock-&gt;info=2Eproto))=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            sock-&gt;reads=2Eaddr=
_defined =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         sock-&gt;reads=2Eaddrlen =3D sizeof(sock-&gt;reads=2Eaddr6);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            status =3D WSAR=
ecvFrom(sock-&gt;sd, wsabuf, 1, &amp;sock-&gt;reads=2Esize, &amp;sock-&gt;r=
eads=2Eflags,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
                         (struct sockaddr *)&amp;sock-&gt;reads=2Eaddr, &am=
p;sock-&gt;reads=2Eaddrlen,</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                                 &amp;sock-&gt;reads=2Eoverlapped, NU=
LL);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        else if (proto_is_tcp=
(sock-&gt;info=2Eproto))</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   sock-&gt;reads=2Eaddr_defined =3D false;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-            status =3D WSARecv(sock-&gt;sd, wsabuf, 1=
, &amp;sock-&gt;reads=2Esize, &amp;sock-&gt;reads=2Eflags,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* the overlapped read will sign=
al this event on I/O completion */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    ASSERT(ResetEvent(sock-&gt;reads=2Eoverlapped=2EhEvent))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sock-&gt;reads=
=2Eflags =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (socket_is_dco_w=
in(sock))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        status =3D ReadF=
ile((HANDLE)sock-&gt;sd, wsabuf[0]=2Ebuf, wsabuf[0]=2Elen, &amp;sock-&gt;re=
ads=2Esize,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                  &amp;sock-&gt;reads=2Eoverlapped);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* Readfile status is inverted fr=
om WSARecv */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  status =3D !status;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if =
(proto_is_udp(sock-&gt;info=2Eproto))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        sock-&gt;reads=2Eaddr_defined =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;reads=2Eaddrlen =3D size=
of(sock-&gt;reads=2Eaddr6);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        status =3D WSARecvFrom(sock-&gt;sd, wsabuf, 1, &amp;sock-&g=
t;reads=2Esize, &amp;sock-&gt;reads=2Eflags,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                             (struct sockaddr *)&a=
mp;sock-&gt;reads=2Eaddr, &amp;sock-&gt;reads=2Eaddrlen,</span><br><span>  =
                            &amp;sock-&gt;reads=2Eoverlapped, NULL);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        else</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            status =3D 0;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            ASSERT(0);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    e=
lse if (proto_is_tcp(sock-&gt;info=2Eproto))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        sock-&gt;reads=2Eaddr_defined =3D false;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        status =3D WSARecv(sock-&gt=
;sd, wsabuf, 1, &amp;sock-&gt;reads=2Esize, &amp;sock-&gt;reads=2Eflags,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
   &amp;sock-&gt;reads=2Eoverlapped, NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        if (!status) /* operation completed immed=
iately? */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!=
status) /* operation completed immediately? */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        /* FIXME: won&#39;t do anything when sock-&gt;info=2Ea=
f =3D=3D AF_UNSPEC */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        int af_len =3D af_addr_size(sock-&gt;info=2Eaf);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (sock-&gt;reads=2Eaddr_de=
fined &amp;&amp; af_len &amp;&amp; sock-&gt;reads=2Eaddrlen !=3D af_len)</s=
pan><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            /* FIXME: won&#39;t do anything when sock-&gt;info=2Eaf =3D=
=3D AF_UNSPEC */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       int af_len =3D af_addr_size(sock-&gt;info=2Eaf);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            if (sock-&gt;reads=2Eaddr_def=
ined &amp;&amp; af_len &amp;&amp; sock-&gt;reads=2Eaddrlen !=3D af_len)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                bad_address_lengt=
h(sock-&gt;reads=2Eaddrlen, af_len);</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            sock-&gt;reads=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            bad_addre=
ss_length(sock-&gt;reads=2Eaddrlen, af_len);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        sock-&gt;reads=2Eiostate =3D IOSTATE_IMMEDIATE_RETUR=
N;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           /* since we got an immediate return, we must signal the event ob=
ject ourselves */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      /* since we got an immediate return, we must signal the event object =
ourselves */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 ASSERT(SetEvent(sock-&gt;reads=2Eoverlapped=2EhEvent));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;reads=2Estatus =3D 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        dmsg(D_WIN32_IO, &quot;WIN32 I=
/O: Socket Receive immediate return [%lu,%lu]&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+             wsabuf[0]=2Elen, sock-&gt;re=
ads=2Esize);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        DWORD socket_status =3D socket_get_las=
t_error(sock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (socket_status =3D=3D WSA_IO_PENDING) /* operation queued? */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            sock-&gt;reads=2Eiostate =
=3D IOSTATE_QUEUED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            sock-&gt;reads=2Estatus =3D socket_status;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            dmsg(D_WIN32_IO, &quot;WIN32=
 I/O: Socket Receive queued [%lu]&quot;, wsabuf[0]=2Elen);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        else /* error occurred */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            struct gc_arena gc =3D gc_new=
();</span><br><span>             ASSERT(SetEvent(sock-&gt;reads=2Eoverlappe=
d=2EhEvent));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    sock-&gt;reads=2Estatus =3D 0;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Receive immediate return [%d,%=
d]&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
     (int)wsabuf[0]=2Elen, (int)sock-&gt;reads=2Esize);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        else</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            status =3D socket_get_last_error(sock);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            if (status =3D=3D WSA_IO_PENDIN=
G) /* operation queued? */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             sock-&gt;reads=2Eiostate =3D IOSTATE_QUEUED;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                sock-&gt;reads=2Estatus=
 =3D status;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Receive queued [%d]&quot;, =
(int)wsabuf[0]=2Elen);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     else /* error occurred */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                struct gc_arena gc =3D gc_new();</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-                ASSERT(SetEvent(sock-&gt;reads=
=2Eoverlapped=2EhEvent));</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                sock-&gt;reads=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                sock-&=
gt;reads=2Estatus =3D status;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Receive er=
ror [%d]: %s&quot;, (int)wsabuf[0]=2Elen,</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                     strerror_win32(status, &amp;gc));<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                gc_fre=
e(&amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            sock=
-&gt;reads=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            sock-&gt;reads=2Estatus =3D sock=
et_status;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Receive error [%lu]: %s&quot;, =
wsabuf[0]=2Elen,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
              strerror_win32(socket_status, &amp;gc));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            gc_free(&amp;gc);</span><br>=
<span>         }</span><br><span>     }</span><br><span>     return sock-&g=
t;reads=2Eiostate;</span><br><span>@@ -2356,99 +2349,103 @@</span><br><span=
> int</span><br><span> socket_send_queue(struct link_socket *sock, const st=
ruct buffer *buf, const struct link_socket_actual *to)</span><br><span> {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (sock-&gt;writes=
=2Eiostate =3D=3D IOSTATE_INITIAL)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    WSABUF wsabuf[1];</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    int status;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (sock-&gt;writes=2Eiostate !=3D IOSTATE_INITIAL)</span><br><span>     {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        WSABUF wsabuf[1]=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int status;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return sock-=
&gt;writes=2Eiostate;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        /* make a private copy of buf */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        sock-&gt;writes=2Ebuf =3D sock-&gt;writes=2E=
buf_init;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        sock=
-&gt;writes=2Ebuf=2Elen =3D 0;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        ASSERT(buf_copy(&amp;sock-&gt;writes=2Ebuf, buf));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* make a private copy =
of buf */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sock-&=
gt;writes=2Ebuf =3D sock-&gt;writes=2Ebuf_init;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    sock-&gt;writes=2Ebuf=2Elen =3D 0;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(buf_copy(&amp;soc=
k-&gt;writes=2Ebuf, buf));</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        /* Win32 docs say it&#39;s okay to allocate =
the wsabuf on the stack */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        wsabuf[0]=2Ebuf =3D BSTR(&amp;sock-&gt;writes=2Ebuf);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        wsabuf[0]=2Elen =3D BL=
EN(&amp;sock-&gt;writes=2Ebuf);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* Win32 docs say it&#39;s okay to allocate the wsabuf on t=
he stack */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    wsab=
uf[0]=2Ebuf =3D BSTR(&amp;sock-&gt;writes=2Ebuf);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    wsabuf[0]=2Elen =3D (unsigned long)BLEN(&=
amp;sock-&gt;writes=2Ebuf);</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        /* the overlapped write will signal this ev=
ent on I/O completion */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        ASSERT(ResetEvent(sock-&gt;writes=2Eoverlapped=2EhEvent));</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        sock-&gt;writes=2Ef=
lags =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* t=
he overlapped write will signal this event on I/O completion */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(ResetEvent(sock-&gt;=
writes=2Eoverlapped=2EhEvent));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    sock-&gt;writes=2Eflags =3D 0;</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        if (socket_is_dco_win(so=
ck))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (socket_=
is_dco_win(sock))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        status =
=3D WriteFile((HANDLE)sock-&gt;sd, wsabuf[0]=2Ebuf, wsabuf[0]=2Elen, &amp;s=
ock-&gt;writes=2Esize,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                           &amp;sock-&gt;writes=2Eoverlapped);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* WriteFile status is inverted from WSA=
SendTo */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        st=
atus =3D !status;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (pro=
to_is_udp(sock-&gt;info=2Eproto))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        /* set destination address for UDP writes */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;writes=2Eaddr_defined =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (to-&gt;dest=2Eaddr=2Esa=2Esa_family =3D=3D AF_INET6)</span><br><span>    =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            sta=
tus =3D WriteFile((HANDLE)sock-&gt;sd, wsabuf[0]=2Ebuf, wsabuf[0]=2Elen, &a=
mp;sock-&gt;writes=2Esize,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                               &amp;sock-&gt;writes=2Eoverlapped);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            /* WriteFile status is inverted fr=
om WSASendTo */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      status =3D !status;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
else if (proto_is_udp(sock-&gt;info=2Eproto))</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            /* set destination address for UDP writes */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            sock-&gt;writes=
=2Eaddr_defined =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            if (to-&gt;dest=2Eaddr=2Esa=2Esa_family =3D=3D AF_INET6)</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                sock-&gt;writes=
=2Eaddr6 =3D to-&gt;dest=2Eaddr=2Ein6;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                sock-&gt;writes=2Eaddrlen =3D sizeof(sock-=
&gt;writes=2Eaddr6);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                sock-&=
gt;writes=2Eaddr =3D to-&gt;dest=2Eaddr=2Ein4;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                sock-&gt;writes=2Eaddrlen =3D size=
of(sock-&gt;writes=2Eaddr);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            status =3D =
WSASendTo(sock-&gt;sd, wsabuf, 1, &amp;sock-&gt;writes=2Esize, sock-&gt;wri=
tes=2Eflags,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
                      (struct sockaddr *)&amp;sock-&gt;writes=2Eaddr, sock-=
&gt;writes=2Eaddrlen,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                               &amp;sock-&gt;writes=2Eoverlapped, NULL);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        else if (proto_is_tcp(sock-&=
gt;info=2Eproto))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            /* d=
estination address for TCP writes was established on connection initiation =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            sock-&g=
t;writes=2Eaddr_defined =3D false;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    status =3D WSASend(sock-&gt;sd, wsabuf, 1, &amp;sock-&gt;writes=2Esize,=
 sock-&gt;writes=2Eflags,</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                             &amp;sock-&gt;writes=2Eoverlapped, NULL);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            sock-&gt=
;writes=2Eaddr6 =3D to-&gt;dest=2Eaddr=2Ein6;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            sock-&gt;writes=2Eaddrlen =3D sizeof(=
sock-&gt;writes=2Eaddr6);</span><br><span>         }</span><br><span>      =
   else</span><br><span>         {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-            status =3D 0;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            ASSERT(0);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            sock-&gt;writes=2Eaddr =3D to-&gt;dest=2Ead=
dr=2Ein4;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  sock-&gt;writes=2Eaddrlen =3D sizeof(sock-&gt;writes=2Eaddr);</span><br><=
span>         }</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        if (!status) /* operation completed immediately? */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            sock-&gt;writes=2Eiostate=
 =3D IOSTATE_IMMEDIATE_RETURN;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        status =3D WSASendTo(sock-&gt;sd, wsabuf, 1, &amp;sock-&=
gt;writes=2Esize, sock-&gt;writes=2Eflags,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                           (struct sockaddr *)&amp;s=
ock-&gt;writes=2Eaddr, sock-&gt;writes=2Eaddrlen,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                           &amp;sock-&gt;writ=
es=2Eoverlapped, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else i=
f (proto_is_tcp(sock-&gt;info=2Eproto))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        /* destination address for TCP writes was established on conn=
ection initiation */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        sock-&gt;writes=2Eaddr_defined =3D false;</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            /* since we got =
an immediate return, we must signal the event object ourselves */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        status =3D WSASend(so=
ck-&gt;sd, wsabuf, 1, &amp;sock-&gt;writes=2Esize, sock-&gt;writes=2Eflags,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
      &amp;sock-&gt;writes=2Eoverlapped, NULL);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        sta=
tus =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        A=
SSERT(0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!status) /* operation completed i=
mmediately? */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;wr=
ites=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        /* since we got an immediate return, we must signal the event=
 object ourselves */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        ASSERT(SetEvent(sock-&gt;writes=2Eoverlapped=2EhEvent));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        sock-&gt;writes=2Estatus =3D 0;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socke=
t Send immediate return [%lu,%lu]&quot;, wsabuf[0]=2Elen,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+             sock-&gt;writes=2Esize);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        DWORD socket_status =3D socket_get_last_error(sock=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* operat=
ion queued?</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
 * Note: both status codes have the same value</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+         */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (socket_status =3D=3D WSA_IO_PENDING || socke=
t_status =3D=3D ERROR_IO_PENDING)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            sock-&gt;writes=2Eiostate =3D IOSTATE_QUEUED;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            sock-&gt;writes=2Esta=
tus =3D socket_status;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Send queued [%lu]&q=
uot;, wsabuf[0]=2Elen);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  else /* error occurred */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          struct gc_arena gc =3D gc_new();</span><br><span>             ASS=
ERT(SetEvent(sock-&gt;writes=2Eoverlapped=2EhEvent));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            sock-&gt;writes=2Eiostate =3D=
 IOSTATE_IMMEDIATE_RETURN;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            sock-&gt;writes=2Estatus =3D socket_status;</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-            sock=
-&gt;writes=2Estatus =3D 0;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Send error [%l=
u]: %s&quot;, wsabuf[0]=2Elen,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                 strerror_win32(socket_status, &amp;gc));</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Send immediate return [%d,%d]&qu=
ot;, (int)wsabuf[0]=2Elen,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                 (int)sock-&gt;writes=2Esize);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        else</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           status =3D socket_get_last_error(sock);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            /* both status code have the ident=
ical value */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    if (status =3D=3D WSA_IO_PENDING || status =3D=3D ERROR_IO_PENDING) /* =
operation queued? */</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       sock-&gt;writes=2Eiostate =3D IOSTATE_QUEUED;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                sock-&gt;writes=2Estatus =
=3D status;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Send queued [%d]&quot;, (int=
)wsabuf[0]=2Elen);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 else /* error occurred */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             struct gc_arena gc =3D gc_new();</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                ASSERT(SetEvent(sock-&gt;writes=2Eo=
verlapped=2EhEvent));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                sock-&gt;writes=2Eiostate =3D IOSTATE_IMMEDIATE_RETURN;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                sock-&gt;=
writes=2Estatus =3D status;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 dmsg(D_WIN32_IO, &quot;WIN32 I/O: Socket Send error [%d]: %s&quot;, (int)w=
sabuf[0]=2Elen,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
               strerror_win32(status, &amp;gc));</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                gc_free(&amp;gc);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            gc_free(&amp;gc);</span><br><span>         }</span>=
<br><span>     }</span><br><span>     return sock-&gt;writes=2Eiostate;</sp=
an><br><span>@@ -2646,7 +2643,7 @@</span><br><span> #ifdef _WIN32</span><br=
><span>         if (rwflags &amp; EVENT_READ)</span><br><span>         {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            socket_recv_=
queue(s, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     socket_recv_queue(s);</span><br><span>         }</span><br><span> #end=
if</span><br><span> </span><br><span>diff --git a/src/openvpn/socket=2Eh b/=
src/openvpn/socket=2Eh</span><br><span>index cc9519b=2E=2E294efb7 100644</s=
pan><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvp=
n/socket=2Eh</span><br><span>@@ -255,8 +255,6 @@</span><br><span> </span><b=
r><span> #define openvpn_close_socket(s) closesocket(s)</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-int socket_recv_queue(s=
truct link_socket *sock, int maxsize);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> int socket_send_queue(struct link_socket=
 *sock, const struct buffer *buf,</span><br><span>                       co=
nst struct link_socket_actual *to);</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2459?usp=3Demail">change 2=
459</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2459?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ie60058ab1f2036a2d277611c6718b061c97efa73 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2459 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--L1DFwXlj4F8=--


--===============3918039495357513983==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3918039495357513983==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3918039495357513983==--

