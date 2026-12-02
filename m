Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1821606A331
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TxA/cvOg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gN+Gt/p6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XSWz5Atw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UXdLAYSY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I6kjEAXRl1165DErlZ7lxXnHmHTcaIVvjXmj6lPGcXU=; b=TxA/cvOg2O3nxOc6+CsrV1aLzZ
	nt6UfwfXOOahDjuhX5zGc93XKJOclxcTf1FLPGefdIGK9QXs8ldby6IXF3Bmrj36ngCYrQOzSyz6A
	jZkewk2jNyAXGx1JL505stkzPWOnurZZA0opS8pN8wmsZRXDHe9vmUE9iERnR1jmBEGw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYibR-000000005P0-1J6P;
	Wed, 02 Dec 2026 11:34:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYibP-000000005Ou-2olY
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:34:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TxAc20Mi4rk7dK4Djmaqnp07mX93gV/YXf8osq1jBFw=; b=gN+Gt/p62PqNZyBM8gz63U7Ie6
 f4HYjj64lwjsz4xIq94uyMkMG+2vz3ZvfRVBKza1hFsHQLmalplxWeuZU0VGPW6txXqv0+ofCrXKc
 MuTRsATh7ordLDdgTbdzNxdpcSstKwpDnWGhp+rE5BMXgH+mVQ3cRNmGffk2wH+Rtirk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TxAc20Mi4rk7dK4Djmaqnp07mX93gV/YXf8osq1jBFw=; b=XSWz5AtwAPCKncpbG6Wvu8G0Vq
 JtDi6FU6TE0ih8Pds0HgqZsq7xkxQh4jQk7ZOBjdJmFlkTrw/Kf13SDjgsOi2I6NBsPm69xhj1azV
 OXhW1+i6A5Xb7dCsuvzN/TYabLQlta6tZzxTcqRi90iJdk4zwvrqfJG9GbAPCn3PlnoM=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYibO-000000004Cy-0pOn for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:34:23 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so103790515e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796211256; x=1796816056; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TxAc20Mi4rk7dK4Djmaqnp07mX93gV/YXf8osq1jBFw=;
 b=UXdLAYSYcKTMmwwx2JQBJuhQxAhRHdDjNznTALGKNXLHm6lJ5+/2OLr/vyI38EnC83
 Q4NbTTwaiiC2+/aHkvZV3DsTbfDgApvvdkhLKrOq2qwse9+SkW5sAegqgFPUC/weJ1PU
 qMGWlovqb5uKrfXuRtcCXJfeAPqD3ss2zk39zyE+mT2Zzt4kBse7d5lSyIA7xagGgsOx
 wSt4QYyk/20olelbvsjZboAtz/QYvpiEYXIJnur7UCDkq4qjSRxyWPkbZeLCKQFuSS1w
 MjYwq0eHNg6ZnfqvVHF9Pqx6sdeIphTrsxu6ukA4e/2P0Fmo7XHWMPTzRPc2mu8FggMw
 vNXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796211256; x=1796816056;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TxAc20Mi4rk7dK4Djmaqnp07mX93gV/YXf8osq1jBFw=;
 b=wyuYOR6plkS1w4YhUlXPMoUetUs2y4brAe0ysE/mHR9MEwLxnf6EAMBH4Wr7pGDirj
 iWtEyvuDJd3aO8h+gFwTWTSIYwq9G4iPJa+foMdi6xF+9fvJS1OOBwLvwhYivFVMpNy+
 KZncoTY4nWSDAlbQKD5Qz5zYX8zM2W0fka9PPo506FARE6NfUpjlTEPQhNPq9KtuAQhE
 qpPUB4Fakwgux8eHu7h54REPnjVGAp4fxefM6CA7+rEOM7gtkXb+w4nQl5pSBt1s+bvP
 gaPklC7dVhkcS4+YCGKke4S2cM0o8I/n9v7IkRxXOw4uN8Z9ZxlIjCJe9U+LabVeyT01
 Am+A==
X-Forwarded-Encrypted: i=1;
 AL+hErESdFnwle1FqdMgVuVhLribocTyLhB5nBJ+BWFqb3oxsDe0xl2EjHN5iehg0SQpseuKgzg7xe3KHnG8DPux@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8Ofy4sY2prCMVVGFiUd8GiYB+wtxzQtMcDlLPILQ/uc4YJEmS5
 iyvLRzYwzwthKXjMr79qC7+BTMGF0T/bZSpGwZtWvc0nDzg/P+UPz2aHXK8KFh4vT0gC0UNTQtV
 CHpteLZgJJ/2ILFKLog7uON0Q9CHfbRYIiJjZpxcB76XBR2NXCOxOeuhJTrTwDa6mRtOe
X-Gm-Gg: AZFdTZe77lamMholNmSTloiHhdstZYKeZos8w+5Xo3PDmcWzJP3EB1TARt6e4nbQw+W
 gu4fqNZ/T30X5+61O1BetYELX1vlTZSO6qfAZK5Nl1Q4pRhOGLfJ8zKNyRYhonj6AoC4d2FRyhp
 DpUBuoEZJiqWnsUt6aLE8yKPZwFZZEmvcLDZc+oFEZdj4X3ja+rt+j5d1QsXGYLs0M8x0B2XS2h
 YNk7jk4+PxME6UmYb3RT8JlbkHEnP/T3OzR+jQZO3zAMAe/lbzEFiSKkCGMRHzdUcCJKldDFJaY
 E1vXg9IpJb6sglMH1+OFAHrfLIdsooYCQwqbUlWOXN4/VJwSyx5DcMwLT9/nE+PMO1ojK6p88Es
 3Wz1OtvAO4v8qNEUS3vvEl9C0ps3bWToQpuQm93viXEJMp88AbSZbdKZ3pFoT7k7P6mf/+UQzBQ
 /ooYnJErZBCdgeP5hloBYd3OpdaKCFtM6biPWE/hyi9A6kD1gKxDnOm3FqQRzlusG1jBQ/DwFvH
 hPg/1JXlJk8lkYNYnY1lNw9qcRnh+dCX9+8om5pkc0s3VnnWppepW5L3T6fCPYp0qNDo4cONXcH
 C2CS7OcRwQBTbCsOdofq5Vlnml+mhG+JAdy6bEwfl8SrsAV2i3huO2baw1TU0y/Y3rBuMadPNeu
 K1YRsDSgGZwaDEv5qIFg5o4rr4/QoLbXiKwGNG17/YxZ11DSyHrcvvN1VZPqYHlKym+qxM2AjLe
 So/gcdiSI9bmg5RQ==
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id
 5b1f17b1804b1-4bbabe2bcfdmr377558955e9.19.1796211255487; 
 Wed, 02 Dec 2026 03:34:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865b1sm1115733505e9.5.2026.12.02.03.34.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:34:15 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:34:14 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 83fb30bb7cb1bb10292695877485a9be679e7870
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fdbcd01d1c597ba14c5c7efdef91f7f96c060784-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYibO-000000004Cy-0pOn
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: don't let
 compression corrupt queued broadcast packets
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6344408536823321863=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6344408536823321863==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qvAXRmWk79o="; charset=UTF-8

--qvAXRmWk79o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Gert Doering=2E

Gert Doering has sub=
mitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=
=3Demail )

Change subject: multi: don't let compression corrupt queued bro=
adcast packets
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


multi: don't let compression corrupt queued broadcast packets

A broadcas=
t or multicast packet is queued once and shared by all
recipients=2E With c=
ompress, compress stub or compress lz4 the byte swap
framing rewrites the p=
acket in place, so every recipient after the
first got it with its first by=
te replaced by 0xFB=2E In TAP mode this
broke ARP and DHCP broadcasts for a=
ll clients but one=2E In TUN mode the
client's kernel rejected the packet, =
logged as "write to TUN/TAP:
Invalid argument"=2E

When the recipient uses =
the byte swap, copy a buffer that is still
queued for other recipients befo=
re handing it to encrypt_sign()=2E

GitHub: closes OpenVPN/openvpn#461
Chan=
ge-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
Signed-off-by: Razvan Cojo=
caru <razvanc@mailbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@mandelbit=
=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377
Message=
-Id: <20261201142809=2E30808-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2E=
mail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42300=2Ehtml
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mul=
ti=2Ec
1 file changed, 14 insertions(+), 0 deletions(-)




diff --git a/sr=
c/openvpn/multi=2Ec b/src/openvpn/multi=2Ec
index 900b5a3=2E=2Ea71a484 1006=
44
--- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -3757,6 +3757=
,20 @@
     {
         unsigned int pip_flags =3D PIPV4_PASSTOS | PIPV6_ICM=
P_NOHOST_SERVER;
 
+#ifdef USE_COMP
+        /* the compression byte swap c=
hanges the packet in place, so
+         * don't let it touch a buffer that=
 other recipients still have
+         * queued */
+        const struct co=
mpress_context *comp =3D item=2Einstance->context=2Ec2=2Ecomp_context;
+   =
     if (item=2Ebuffer->refcount > 1 && comp && (comp->flags & COMP_F_SWAP)=
)
+        {
+            struct mbuf_buffer *mb =3D mbuf_alloc_buf(&item=
=2Ebuffer->buf);
+            mb->flags =3D item=2Ebuffer->flags;
+        =
    mbuf_free_buf(item=2Ebuffer);
+            item=2Ebuffer =3D mb;
+     =
   }
+#endif
+
         set_prefix(item=2Einstance);
         item=2Einstan=
ce->context=2Ec2=2Ebuf =3D item=2Ebuffer->buf;
         if (item=2Ebuffer->=
flags

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8d42480437270=
7a23fdc6fe77163cffabf72ea00
Gerrit-Change-Number: 2377
Gerrit-PatchSet: 3
G=
errit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: =
Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Em=
uc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--qvAXRmWk79o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Gert Doering=2E </p>
<p>Gert Doering <strong>submitte=
d</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2377?usp=3Demail">View Change</a></p><div style=3D"white-space:p=
re-wrap"></div><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">multi: don&#39;t let compression corrupt queue=
d broadcast packets<br><br>A broadcast or multicast packet is queued once a=
nd shared by all<br>recipients=2E With compress, compress stub or compress =
lz4 the byte swap<br>framing rewrites the packet in place, so every recipie=
nt after the<br>first got it with its first byte replaced by 0xFB=2E In TAP=
 mode this<br>broke ARP and DHCP broadcasts for all clients but one=2E In T=
UN mode the<br>client&#39;s kernel rejected the packet, logged as &quot;wri=
te to TUN/TAP:<br>Invalid argument&quot;=2E<br><br>When the recipient uses =
the byte swap, copy a buffer that is still<br>queued for other recipients b=
efore handing it to encrypt_sign()=2E<br><br>GitHub: closes OpenVPN/openvpn=
#461<br>Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00<br>Signed-off-=
by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Antonio Quar=
tulli &lt;antonio@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2377<br>Message-Id: &lt;20261201142809=2E30808-1-gert@=
greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-dev=
el@lists=2Esourceforge=2Enet/msg42300=2Ehtml<br>Signed-off-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/multi=2Ec<br>1 fil=
e changed, 14 insertions(+), 0 deletions(-)<br><br></pre>
<pre style=3D"fon=
t-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/s=
rc/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><span>index 900b5a3=
=2E=2Ea71a484 100644</span><br><span>--- a/src/openvpn/multi=2Ec</span><br>=
<span>+++ b/src/openvpn/multi=2Ec</span><br><span>@@ -3757,6 +3757,20 @@</s=
pan><br><span>     {</span><br><span>         unsigned int pip_flags =3D PI=
PV4_PASSTOS | PIPV6_ICMP_NOHOST_SERVER;</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#ifdef USE_COMP</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* the compression byte swap chan=
ges the packet in place, so</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+         * don&#39;t let it touch a buffer that other recipients st=
ill have</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * =
queued */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        co=
nst struct compress_context *comp =3D item=2Einstance-&gt;context=2Ec2=2Eco=
mp_context;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if (item=2Ebuffer-&gt;refcount &gt; 1 &amp;&amp; comp &amp;&amp; (comp-&gt;=
flags &amp; COMP_F_SWAP))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        struct mbuf_buffer *mb =3D mbuf_alloc_buf(&amp;item=2Ebuffer-&gt;bu=
f);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            mb-&=
gt;flags =3D item=2Ebuffer-&gt;flags;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            mbuf_free_buf(item=2Ebuffer);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            item=2Ebuffer =3D mb;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span>         set_prefix(item=2E=
instance);</span><br><span>         item=2Einstance-&gt;context=2Ec2=2Ebuf =
=3D item=2Ebuffer-&gt;buf;</span><br><span>         if (item=2Ebuffer-&gt;f=
lags</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2377?usp=3Demail">change 2377</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I8d424804372707a23fdc6fe77163c=
ffabf72ea00 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2377 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D=
"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartull=
i &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
=

</body></html>
--qvAXRmWk79o=--


--===============6344408536823321863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6344408536823321863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6344408536823321863==--

