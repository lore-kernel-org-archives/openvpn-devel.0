Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92619606A326
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=e1dCv6UK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CjIdO5gr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z9yllexd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Sm1zStRL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LL0A7lHNOg/+fo90S3GINDG6U0qbPp0DQhFLwbGvHgY=; b=e1dCv6UKUcq6a2HuxJUAXMTsuF
	Mk6wf2iwH74zcsambCcNclBiWunpsOiMWc7hD0y11A/7ZaVODsG5YjBCf2n5zidecpRPPeFgHuJqY
	SQZXglnG8b3m9SggyClX0f05AnTwuXFQBuuHBHpjoXvLtfYHWwA8sC0A3mx4j/+8ygaU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdY2A-000000002EB-3DRa;
	Tue, 15 Dec 2026 19:17:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdY2A-000000002E5-0RRW
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 19:17:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y4y0bcY8+b8BxhtuyXmQ6D3gwqTEW2DVlQz9fTO23mY=; b=CjIdO5gr8OhJq5ydIDdxj107TZ
 YkoOK3E8ZtHEicWdRyYYzW8DiNvS/hJLZgypxkUIcTBApjqMxEkmf/4wt0rQOg9zguKUPkPQGl6Dy
 NaROoBhoPSJ2qUGGjzM4noBr6dLU9zUoMXrwmkjPOI6C5+9NwLrvcOEFNsU6WAsa0JAM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y4y0bcY8+b8BxhtuyXmQ6D3gwqTEW2DVlQz9fTO23mY=; b=Z9yllexdXuqfXPFAZtfYobxKWX
 6AJPfecaMKghEQ848OOrFLaRMZJB4592CyhcJdAV36FVGNktStuj4K9YbT2nTSNjl55EAwBqP2a8X
 FNSczgJabQ1gD83cg8LyPHisukWKEHjeLJKoCgCrZXUZBqFpz7RjX/8RlPf2JhFUP6eI=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdY28-000000001aw-32I2 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 19:17:58 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso767015f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 11:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797362270; x=1797967070; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=y4y0bcY8+b8BxhtuyXmQ6D3gwqTEW2DVlQz9fTO23mY=;
 b=Sm1zStRLb8nDbMXuzVsvsYmwCpSpWS2wnF+NSQzeWxVxhhO48ZHtJax16Zv2soqIUg
 kKNANdqO50MfKJron+vWzR8uq/FxBGgBlNAuu5Wi5j8HGe4RpEVTdL4gUaqvqGWgQwEP
 BHqEW4CdSCfGAtazpyDYsSUxWgO1MFkoSdT9npdWPT8wsHTP8sEFIKQ19u05he4bAd5D
 mumKhnMyaeszszo2NLb9T6nZ687U9XFsIZ2juxoc4CbZVYSyvX2drpCfNjrEt2UkkuuE
 xZam1cCXZZWz3vNf+WjTV5QL5tAvzXaUnzKJXh5zIwD/FhJuV3SVkbDjl2EEpLhZeeBJ
 YHDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797362270; x=1797967070;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=y4y0bcY8+b8BxhtuyXmQ6D3gwqTEW2DVlQz9fTO23mY=;
 b=xLtJvO8vWJILSG9CHG3fs6hiYhRJ+eo+JC9FldznPiV1SVscF1VBggFOl5dstsSZW8
 oFFtaza0I0Ew++aV1wU/wnkFKqjSBbu3NwFG/lIYYEI28phBRrA3dapjFJddzd34C4pH
 brEiqu7W4I4i83zaDFPhwPzIgvEsfRiia61B57p0sUNWCdnsiGD4abHgfg4oM6RuCSxg
 0FR9gYKfcOWHdDWosv05p1H7WJWEBoInbvv2SAix6xE/EzyyfQucopDyWsAasFhgfYMA
 KjhQe0RvetpA3K3BhMc6kg8aseW4p9/tJv1Vli1L/zh+HkHbUhj2MT4RJra2aceKyv67
 BFag==
X-Gm-Message-State: AB4q+uGd47LBEXfYUGaXcMwLjwumutRA33ThB8MaAwTee80zU/FXytq1
 41AaEP4eR8DVVxiDskFcz6e9b//H0XIVY/mDmf9vg6rMJ08nVVO6FSFdCCDAdOnSnFiUFyfdiHL
 5J8MYa/yCxZhFTczA7Bag+TPEbFplioiRCO/p8jy1oAZIQSfpLXGalysumKL/1DiC3BWCmz4s42
 wsT0Texw==
X-Gm-Gg: AZFdTZcjXrJKj9qCZN6I3ou+yAf1QE8uS2XFr8stJeUubodxpOciCxWtz/kDMkbWPSa
 TujFplp+68W6NPaXjiZdFnD7ldrG0srLkRPoCJFuhmbFrjSWicKoZ+MVZlvmiC64+3T7IQgLKbQ
 zLMOrEdkXmEz9C96Qoc3K+BkQ4Q1lyuqSdSUEL8x7UaZ5LN57PsAYNPG1KeFmcXF+F2SGmSpIlL
 ika4qRWS6B0M6iFVJp+agOyFcoLVRe+qeTWZu80FEOqOGKVabIZP2IADkWOJ/B5jlUkaVdncII1
 cCK3g60X6yx7faK1jVBC/KXCUEe1O6in4e/Fst0NVsCZCl5Dc6WK134u18vZutsNRhCTgCsTBOD
 Ow0HQmZJn0TiwRDlZTNEYWrnO4rNPmUs6j5ZlBXTHWSHzYVnV/AK3gLYF80QFp9RIM4sENsvllc
 /8xJyFjUPLX7Vrjmc8qO2p9msJbg+iyMZDiHfE8CRTBN8UXBBEUeR4MfjSRFdcNS5mps8KM5r9D
 D3ZoZpT/d1pQGJPMe8yW350Q7CF4zmVgv4I0t8YgYSg7mLCwUHFU6Jm6POY7WxsSURt56ceHRMl
 4eW9qF8OcjR8bXx1hHA4ki9DJ6XYdJBAfiHDKyV4FqQF7r46CRW9+2sR/HSfH4Z7Ygq+vnerWhK
 RkXubqhJV7mv2+c5wOFAdf7/HL1a6dJ4fKxPwwtX4DrQS2y2J58O8Vn+98Lw6z8AHinwTD3HhCg
 9vWzT6jyH8F7IMrYVklmxvIvXCr1shDpxJZ4S3xg==
X-Received: by 2002:a05:6000:29d5:b0:4b7:6dcb:e909 with SMTP id
 ffacd0b85a97d-4ea5ba89075mr303818f8f.8.1797362269969; 
 Tue, 15 Dec 2026 11:17:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41d11dsm402760f8f.44.2026.12.15.11.17.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:17:49 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 19:17:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
X-Gerrit-Change-Number: 2437
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2437?usp=email>
X-Gerrit-Commit: e10ef02c66357e3d97d5570b0ce61e4d1bebb200
In-Reply-To: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
References: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYyMDQ4MDAwLkkwZDcyMmYzNjczZTAxNzY0NWU2ZGI4ODdkODI5Yjg5NzZjYjdmNTlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3ff7f6882e0ff9f1151312a4698f59120598a7f9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdY28-000000001aw-32I2
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: forward: don't read
 the opcode of a dropped packet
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8489375066484850599=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8489375066484850599==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cd3LDxeOtYU="; charset=UTF-8

--cd3LDxeOtYU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2437?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: forward: don't read the opcode of a dropped packet
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

forward: don'=
t read the opcode of a dropped packet

When link_socket_bad_incoming_addr()=
 rejects a packet, it sets the
buffer length to 0, but process_incoming_lin=
k_part1() still read the
opcode from the stale first byte=2E With DCO, a pa=
cket from an unknown
address starting with a P_DATA_V1 opcode logged that t=
he server must
be upgraded=2E This only happens during the TLS handshake: o=
nce the peer
is handed to the kernel, it drops such packets itself=2E

Only=
 read the opcode while the buffer holds data=2E

Change-Id: I0d722f3673e017=
645e6db887d829b8976cb7f59f
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=
=2Eorg>
---
M src/openvpn/forward=2Ec
1 file changed, 2 insertions(+), 3 de=
letions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/37/2437/2

diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=
=2Ec
index fb2402b=2E=2Ee952663 100644
--- a/src/openvpn/forward=2Ec
+++ b/=
src/openvpn/forward=2Ec
@@ -1072,8 +1072,6 @@
 
         if (c->c2=2Etls_mu=
lti)
         {
-            uint8_t opcode =3D *BPTR(&c->c2=2Ebuf) >> P_OP=
CODE_SHIFT;
-
             /*
              * If DCO is enabled, the kernel=
 drivers require that the
              * other end only sends P_DATA_V2 pa=
ckets=2E V1 are unknown
@@ -1082,7 +1080,8 @@
              *
             =
 * This can only happen with particular old (2=2E4=2E0-2=2E4=2E4) servers=
=2E
              */
-            if ((opcode =3D=3D P_DATA_V1) && dco_enab=
led(&c->options))
+            if (c->c2=2Ebuf=2Elen > 0 && (*BPTR(&c->c2=
=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_DATA_V1
+                && dco_enabled=
(&c->options))
             {
                 msg(D_LINK_ERRORS, "Data Cha=
nnel Offload doesn't support DATA_V1 packets=2E "
                         =
           "Upgrade your server to 2=2E4=2E5 or newer=2E");

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0d722f3673e017645e6db887d829b=
8976cb7f59f
Gerrit-Change-Number: 2437
Gerrit-PatchSet: 2
Gerrit-Owner: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--cd3LDxeOtYU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru <strong>=
uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">forward: don&#39;t read the opcode of a dropped packet<br><br>Whe=
n link_socket_bad_incoming_addr() rejects a packet, it sets the<br>buffer l=
ength to 0, but process_incoming_link_part1() still read the<br>opcode from=
 the stale first byte=2E With DCO, a packet from an unknown<br>address star=
ting with a P_DATA_V1 opcode logged that the server must<br>be upgraded=2E =
This only happens during the TLS handshake: once the peer<br>is handed to t=
he kernel, it drops such packets itself=2E<br><br>Only read the opcode whil=
e the buffer holds data=2E<br><br>Change-Id: I0d722f3673e017645e6db887d829b=
8976cb7f59f<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
<br>---<br>M src/openvpn/forward=2Ec<br>1 file changed, 2 insertions(+), 3 =
deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/37/2437/2</pre><pre style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/fo=
rward=2Ec b/src/openvpn/forward=2Ec</span><br><span>index fb2402b=2E=2Ee952=
663 100644</span><br><span>--- a/src/openvpn/forward=2Ec</span><br><span>++=
+ b/src/openvpn/forward=2Ec</span><br><span>@@ -1072,8 +1072,6 @@</span><br=
><span> </span><br><span>         if (c-&gt;c2=2Etls_multi)</span><br><span=
>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  uint8_t opcode =3D *BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>       =
      /*</span><br><span>              * If DCO is enabled, the kernel driv=
ers require that the</span><br><span>              * other end only sends P=
_DATA_V2 packets=2E V1 are unknown</span><br><span>@@ -1082,7 +1080,8 @@</s=
pan><br><span>              *</span><br><span>              * This can only=
 happen with particular old (2=2E4=2E0-2=2E4=2E4) servers=2E</span><br><spa=
n>              */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         if ((opcode =3D=3D P_DATA_V1) &amp;&amp; dco_enabled(&amp;c-&gt;op=
tions))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
if (c-&gt;c2=2Ebuf=2Elen &gt; 0 &amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;=
&gt; P_OPCODE_SHIFT) =3D=3D P_DATA_V1</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                &amp;&amp; dco_enabled(&amp;c-&gt;options=
))</span><br><span>             {</span><br><span>                 msg(D_LI=
NK_ERRORS, &quot;Data Channel Offload doesn&#39;t support DATA_V1 packets=
=2E &quot;</span><br><span>                                    &quot;Upgrad=
e your server to 2=2E4=2E5 or newer=2E&quot;);</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demai=
l">change 2437</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2437?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2437 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn=
-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</b=
ody></html>
--cd3LDxeOtYU=--


--===============8489375066484850599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8489375066484850599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8489375066484850599==--

