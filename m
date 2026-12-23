Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C8560A2639
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D3/QxPlM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UN+FtPAi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YHHLityB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HdwtNyna
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jM7dprZqHRDAKoCe6QLHv7hQgBu3egX7m0laSQLbytM=; b=D3/QxPlMreXMDFquWtTotxFLof
	VFSFeYJfeXx5rEslreLj+cTIvaxXtfXbtUe5bkDxkNZBlSCEFLCfEehqCqLCSFbeKGgPvOXWe8rzY
	kya3xn8WlkvEFhpqMd6qryvQ2EJRPD+QkCj8TyngWZKwKTpuheYsuULp3GyxmT5oTwhw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKxf-000000007b7-0ona;
	Wed, 23 Dec 2026 11:56:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKxH-000000007ao-3Zye
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:56:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uNE3nuV2EZIEp7IR7PnPJ8xVts6/MR4o0PxBtFzequY=; b=UN+FtPAiWpD5tzr3baq50KVDUL
 RH2nBRLIbeIcIozQfW0DX5H8kTdrkjUT19wCCjRHnRHks3B19wmEhFX3cAqstI0qo2ehhSwwVYOl9
 aMdBblhtW3hQglyT8es9ETwnH7h+iHL3ECw8enr5tCzOROfDb7XdHpJhKm6rL9qhF+2k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uNE3nuV2EZIEp7IR7PnPJ8xVts6/MR4o0PxBtFzequY=; b=YHHLityBykqPDRZ9IXFbCybA0J
 rbcMEJzs4eAhDtYR4vYED6Y4g+X989ro9v6L18EpA2h9MMAeTBQkh8fLZyrHIURU+Hh3ixg6ThP+A
 7wqkzserJcxr6r/Ib6J5kbrZp0DOkQj6tIcF89VjXH19OkrdeZU8ePsZ4wAUsJwUkvlQ=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKxD-000000004pO-47dA for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:56:26 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so16237835e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026977; x=1798631777; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uNE3nuV2EZIEp7IR7PnPJ8xVts6/MR4o0PxBtFzequY=;
 b=HdwtNynaqavVkzwGPrILH8mnvrzeM4Q88tfaIe3+DeHKsbyyMEHwvMbRSCnxaOncMr
 4b4M3RBmDFDreSl7H1yDEuJXzCM3H8FSMnU4XhRsNwBHZrH8HSEA3MI1oO/lZ5qEFZv6
 a0gL+ssz+EMKy7BMxcsYOfKoH2I4hFgsLh92iADEiNX8SkLqYlfj4zJehBnng9EncZ6h
 s5AMrbg94rbd3q+X1oXCig+UE6R0KCDgnc5jXzCajHupD05UF8vTcEbzeRggxv0/rfQ6
 yI0EjjzGAPn9q0r7uXB/EgjJIglWwrzLWw7jrcy6Z/SSJBs6PfDFCRny69ReeH1sehAQ
 xF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026977; x=1798631777;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uNE3nuV2EZIEp7IR7PnPJ8xVts6/MR4o0PxBtFzequY=;
 b=IFCOtby1NlhzZPP4V1waTiHn6Q0UY+cM0WVZ/zIY9ncVFkraR/FL3TOksgNxPANy+M
 MbGLXn+8rMkULZXKLM0G2u8OKvQ4aLHse88piF0aEQcfrSzBHDmBktv+uN1xmM3+61ns
 Y3wyLydrB9fBY+6QdOv3w7qqr8u0HfWNxvL//hwvNLpQtd+BL0DXDP+dHGUIVPn6itIV
 nQlW5bV9jXYdvCSYmPgu8VMkG5WfZFJEwguI2HRXa4QKD4UtZlsHsfYDUOgKknWRR/pB
 mG8NLeCiWSCxQNfoN6W+g5IM4sxKap3Wr+M02OVFSsZK5tOc8GHBwww8fEkIFdwCvzYV
 k/Iw==
X-Forwarded-Encrypted: i=1;
 AL+hErGo3c6JXi4I2zkYcI1h3mepk99jLY5/foFSzJmFubQ6wzbvZhfBTGoKUy08pw6Oen5cy8ov2n2QgH4ZlyoN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH5OBiCMs8lWQHezdDlpstMHu7TfKCo4Sn/EB4sebqmhB+PUUsK
 NQ8KTNoYOXOY6sCcy38Sz7xqoj+h/tZMDV/xZoE+NKC8Lm9FNE1rV6WBC+X6VYi9c7b1n40ziEb
 zdaryKmFAIz6TW2WsFNMLHA9ccmCvgvGNlU656cY/A4S2+hL/RGGWIfwCn7VNxTwz4Ltu
X-Gm-Gg: AZFdTZca0j7M+c0pvQ01bRdjVH1PdMV/dEjEAx1IMzdgOhZjUtmFGjgKBHVok0uW0qx
 vMm3ObtxB6n5DJQGCtyIQofvfeLahW0t6p3xWkz8SHWdlolmrgr5nfbzNA0rjRY594o98gFUfbw
 CYPI/F7AE7d2dD0WzIEibBfaTJiRgT686n2J6RPeknJHG2oWrXe+pxQLTGEhB/orCT8F+VzeA9H
 vIaZn9wuIIFKQbkuxXniVfD7kvi0gSulXe44FEzmCZHCONzL0CW3AWSG/2oxgJSKvGoNtr7uLzn
 yc7mdgKm9AUM3/uxHx06UgUqhAPrm8Ajp1u4WtcIIzz7PO0+Nz3HI0XdbPaltEYOCzCtvyoSH9t
 n3E+SMzv+RHYSaZlPO8XDCURofNXr/rXQSyCE9+jkr/7uYsMkQcXLpy20PFX47tuvhXA1jdSEp+
 Qj3Dd2H21YhgkrZeh3neKo122/MsKNuMPvFvFGL9Pof2lbzGRTMY548cUeHOgXsNJ+y6Dfv3Gdd
 wbOTzZBRr+xEL+RCfxxay9bzGOV22PLEKM8Bsm1AWWG9g0s6fn/BtXAUbtvIOXK+61EJ5zDT0km
 DAJzC26eUpNgccPtZKltAN2rsSvtCwLd3AeawvTG1+9uHUzA1JTY5x6PRxGXf8VicOtctE4KlbX
 YYUMcfcf5IEWFta5pCbl9E71zODu6dcJCXqU6B6+DH+XL2gCtG30ynCNuj4VzRhu1TrcVZVWzkB
 KVK+2YsTALHYFBEr69J5mOJ+ByEGm7nxyQ4U9EUdy3SJ42396wwVj/ct00vPE=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bdcf8b07cemr101633665e9.20.1798026977231; 
 Wed, 23 Dec 2026 03:56:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm244289945e9.1.2026.12.23.03.56.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:56:16 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:56:16 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
X-Gerrit-Change-Number: 2458
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2458?usp=email>
X-Gerrit-Commit: 8208da49ac1b412ec65d918dd669543ed12b95b3
In-Reply-To: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
References: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkkzMDVlMDljZWI4ZmU0NzI3NjM4YjM5ZTIwY2M3MzhhYTIzZjJmNDNjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a190b58e8966c907a14831a97f62c2dcc350c49b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKxD-000000004pO-47dA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: Do not
 pretend getpeername returns a socket
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4450078690935752863=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4450078690935752863==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="f+xIXum1Ggg="; charset=UTF-8

--f+xIXum1Ggg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2458?usp=3Demail )

Change subject: socket: Do not pretend getp=
eername returns a socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

socket: Do not pretend getpeername returns a socket

getpeern=
ame only returns a success indicator=2E
This still seems to work by acciden=
t, but is
definitely wrong=2E Found due to the sign-conversion
warning this=
 causes on Windows=2E

Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c=

Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2458
Message-Id: <20261222220610=2E26181-1-gert@greenie=2Emu=
c=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261222220610=2E261=
81-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emu=
c=2Ede>
---
M src/openvpn/socket=2Ec
1 file changed, 4 insertions(+), 6 del=
etions(-)




diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
=
index 27b4236=2E=2Ec579788 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/op=
envpn/socket=2Ec
@@ -471,15 +471,13 @@
      */
     socklen_t remote_len_a=
f =3D af_addr_size(act->dest=2Eaddr=2Esa=2Esa_family);
     socklen_t remot=
e_len =3D sizeof(act->dest=2Eaddr);
-    socket_descriptor_t new_sd;
+    s=
ocket_descriptor_t new_sd =3D SOCKET_UNDEFINED;
 
     CLEAR(*act);
 
     =
if (nowait)
     {
-        new_sd =3D getpeername(sd, &act->dest=2Eaddr=2E=
sa, &remote_len);
-
-        if (!socket_defined(new_sd))
+        if (getp=
eername(sd, &act->dest=2Eaddr=2Esa, &remote_len) !=3D 0)
         {
       =
      msg(D_LINK_ERRORS | M_ERRNO, "TCP: getpeername() failed");
         }=

@@ -503,14 +501,14 @@
         ++foo;
         if (foo & 1)
         {
-  =
          new_sd =3D -1;
+            new_sd =3D SOCKET_UNDEFINED;
        =
 }
     }
 #endif
 
     if (!socket_defined(new_sd))
     {
-        msg(D=
_LINK_ERRORS | M_ERRNO, "TCP: accept(%d) failed", (int)sd);
+        msg(D_=
LINK_ERRORS | M_ERRNO, "TCP: accept(" SOCKET_PRINTF ") failed", sd);
     }=

     /* only valid if we have remote_len_af!=3D0 */
     else if (remote_l=
en_af && remote_len !=3D remote_len_af)

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
Gerrit-Chang=
e-Number: 2458
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--f+xIXum1Ggg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2458?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">socket: Do not pretend getpeername=
 returns a socket<br><br>getpeername only returns a success indicator=2E<br=
>This still seems to work by accident, but is<br>definitely wrong=2E Found =
due to the sign-conversion<br>warning this causes on Windows=2E<br><br>Chan=
ge-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c<br>Signed-off-by: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2458<br>Message-Id: &lt;20261222220610=2E26181-1-gert@greenie=2Emu=
c=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261222220610=
=2E26181-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@=
greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/socket=2Ec<br>1 file changed=
, 4 insertions(+), 6 deletions(-)<br><br></pre>
<pre style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn=
/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 27b4236=2E=2Ec57=
9788 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><span>++=
+ b/src/openvpn/socket=2Ec</span><br><span>@@ -471,15 +471,13 @@</span><br>=
<span>      */</span><br><span>     socklen_t remote_len_af =3D af_addr_siz=
e(act-&gt;dest=2Eaddr=2Esa=2Esa_family);</span><br><span>     socklen_t rem=
ote_len =3D sizeof(act-&gt;dest=2Eaddr);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    socket_descriptor_t new_sd;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    socket_descriptor_t new_sd =3D SOCKET_UN=
DEFINED;</span><br><span> </span><br><span>     CLEAR(*act);</span><br><spa=
n> </span><br><span>     if (nowait)</span><br><span>     {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        new_sd =3D getpeername(sd, &a=
mp;act-&gt;dest=2Eaddr=2Esa, &amp;remote_len);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        if (!socket_defined(new_sd))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (getpeername(sd, &amp;act-&gt;dest=2Eaddr=
=2Esa, &amp;remote_len) !=3D 0)</span><br><span>         {</span><br><span>=
             msg(D_LINK_ERRORS | M_ERRNO, &quot;TCP: getpeername() failed&q=
uot;);</span><br><span>         }</span><br><span>@@ -503,14 +501,14 @@</sp=
an><br><span>         ++foo;</span><br><span>         if (foo &amp; 1)</spa=
n><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            new_sd =3D -1;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            new_sd =3D SOCKET_UNDEFINED;</span><br><span>         }=
</span><br><span>     }</span><br><span> #endif</span><br><span> </span><br=
><span>     if (!socket_defined(new_sd))</span><br><span>     {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        msg(D_LINK_ERRORS | M_ERR=
NO, &quot;TCP: accept(%d) failed&quot;, (int)sd);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        msg(D_LINK_ERRORS | M_ERRNO, &quot;TC=
P: accept(&quot; SOCKET_PRINTF &quot;) failed&quot;, sd);</span><br><span> =
    }</span><br><span>     /* only valid if we have remote_len_af!=3D0 */</=
span><br><span>     else if (remote_len_af &amp;&amp; remote_len !=3D remot=
e_len_af)</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2458?usp=3Demail">change 2458</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I305e09ceb8fe4727638b39e20c=
c738aa23f2f43c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
58 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--f+xIXum1Ggg=--


--===============4450078690935752863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4450078690935752863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4450078690935752863==--

