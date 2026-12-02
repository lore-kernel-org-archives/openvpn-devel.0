Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23EB606A686
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ROSUINRS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R7uM6YZX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SFShvR1t;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ftmTL/RT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8OiNGXfl1+q2wdM+/fIx9Gj7ekRZVMSKgjbQUpWpih0=; b=ROSUINRSLWcSPCZV/da6OqzEoz
	ZDB1rdE3ULgM0DlOIY9yeJImcNsEUVHEEKgEvgoIAjrGSesZGGI0JENzTkhOgNyKh/STr9ILrzqP4
	G9YSfOmKM8jweK9q9WsZEgE8T3Rb1DdcU43YQbNghN77phQw5NlELooUe5sdh0x0zQeE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYibR-000000002ZU-0eZV;
	Wed, 02 Dec 2026 11:34:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYibO-000000002ZB-0q1U
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:34:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+XOFPX2YuZwAmCx6ivlZdvUZBNwgMetZx2mUfhh90xk=; b=R7uM6YZXsSqZ0e6L+9awdAb7dh
 NcbeKzSGgqq9ECLgUu7DPmBnJhTTl35MutOSqUBMK5yjG3y7heslYoNKGwDg+me00benlVhbWNoAa
 YqUnef6N64KXqDGOx0fzVnOF6xbWFtxv9UcB3Blua8EbFoEoTLDBhW/L9ajbLkrckO+k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+XOFPX2YuZwAmCx6ivlZdvUZBNwgMetZx2mUfhh90xk=; b=SFShvR1t4J6r3KdYDyzrtghkHH
 w/4Wngc58LthMF9TbeJwwg/sUk79R5og41pmtkwo5FXrL0GrOvVFnKwtP4mGDje2qhEC/0zTLi7hF
 LpvXI7eVfQuTnkqJ53wv7CLJ4YoomIQ2RFxMJ3cXtGZVnQUGQDDA3AkaExDfUJvl/OYY=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYibM-000000007vK-1P83 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:34:22 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so103790165e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796211254; x=1796816054; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+XOFPX2YuZwAmCx6ivlZdvUZBNwgMetZx2mUfhh90xk=;
 b=ftmTL/RTZq7mmrDLltF4X6j7chGVa8sD6nConJGITgcuQEtCarUoObrV5v3Lil7xap
 EXqbbsVJ+CpPpOKXkyIbGn26RRSngA8/9Q5Iwq6dD6tDcqxu8fVHyI5pzD9vo4yPxi4v
 F7Z7z48Y6Tkodw4C0ybEeJU8/bn9a8hRWSOG3G6OuGgSFnART+EdrAI5716j9cTl/oW6
 OZ0Xuco/hdfGA5oEL6MH4wfJaRPoO+fwKva0qEEL8Ig2XIVav37AntD9UuNKvQ4Bpk7l
 u7ib33XvnGaagbIqE4ZyEnV9wIIVzVEpFDnFWw0SJQehmFrcv5qxiY1R3Aol63v0GhH2
 uPRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796211254; x=1796816054;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+XOFPX2YuZwAmCx6ivlZdvUZBNwgMetZx2mUfhh90xk=;
 b=RMJ+pGW4T1Wfgd9Mos0j9h39PYvZM33r9h06b0jH/0EgEjLhpxu924Luu4jys8xxlm
 4DZ384lm9SDI29mllfBVRm5UADC8/npzfyfdt+FOsQ5uBJoHwZ3tH5Whe2AJ3hFukXd/
 cmOwo7wLYH0lTJQEGI1jrlMLzxRcYAEOWmr4RJtRGYlDqrrhPWgTVb1GRFXAYsYtRXCv
 zi61Nl9OmwSBUXFt9gvqIIicLPB4AxuZVfX0pkDYNirfneDopQN7x/MVjvwnuflFFHzf
 Kk/ywUlzJAAkCGtgIkVMR9buXL6el48obR2BshcpEY6hYGuZjgAppfw1XW3Oh+c14uMg
 HL7Q==
X-Gm-Message-State: APuU4Z9LuGA4yBPIKE5OsttFDbfiV6dq1Q+njRnoHuiCjVh8gL78mlS/
 lWgoo9pDioYUSHUUf02/hMMbADPWf+P/ld0w0C8tA91IBWu2h6SNWVIPngiYZ5FLGIaEyqFeQ6/
 MeCYZRxmi1mfj60l5jabCk4ka6wp91mVEsrBa/nsiXdYyaO+n0ydS1pE4+16v4IJDmRaw
X-Gm-Gg: AZFdTZfPi6oExFfM6OTyvhGa0zbujb0cSAFlfaJvQ80HX9F67WjK3KA7aVPxh0yqIhB
 RzjDTbbG858+ZpFTwFMr8w6zhqbr/sBOqCpqW0hmE3XGhSx3buXlDq3CRBw00WJetRxSyG4GBYZ
 9+JNCdRB2pfzKFhZylLTNa/xYK29xYJq+IgXHTrFuT9RHmSTHtwyOl0HJF+ri2OTmyiT7B0+rgV
 5/NyZVDEppmiZu+mXaWEjiW5OVTFACU8jPml0idBbXRJbr1o1JGlMGIkvLncflM5Le8D0IsvSAL
 LjseUh1eis5hjLQ6yc4IBvbhzuZm/vtS8OgMPXg8ncQw990q/d3k70K350Kab5IA5zRb412dETb
 x1E5phR1BFGDLiX7y6NNixAwyGZODLI36kUkcx9jF8ZqtLae45CErAeUwntml1Bc9mKskdINhIV
 KqDEbZhU1EXqhqcKnEUBSS0cSKZagRspf/GGnOvQF1lUxlI0P9lYYnjIyWkvJsITzVIDfDpE+vW
 t/MrR2DrqyDeUkshL1oydZv6Hme8AhAxtgH30Y9WkWaRq6uiP3m+2E0oDy6vvcXUz3g/FgiHf5L
 lU4xmMxnkAL8FT4DoWhJ9diG8YX5OmJ14bj6WaXDnKZuAK5n9fKpmKl6H+rxFazQx/10xFjreK/
 aJEqZmV8WAXYilUqduTTnGpS428Thx2QwRFMCbxIU6NfSwuCZiHHK+R8uFPdXrmR8I4xn72kf2k
 CfkXrlLHUnptx0Ke4+jsWFVKPdXVvipTjfuqk=
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bb889234a7mr760902325e9.16.1796211253390; 
 Wed, 02 Dec 2026 03:34:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a1e8bsm887068455e9.9.2026.12.02.03.34.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:34:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:34:12 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 83fb30bb7cb1bb10292695877485a9be679e7870
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fdbcd01d1c597ba14c5c7efdef91f7f96c060784-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYibM-000000007vK-1P83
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1410216786072006607=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1410216786072006607==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="d74VnqGz+Ss="; charset=UTF-8

--d74VnqGz+Ss=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Gert Doering=2E

Gert Doering has upl=
oaded a new patch set (#3) to the change originally created by R=C4=83zvan =
Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail )=


The following approvals got outdated and were removed:
Code-Review+2 by A=
ntonio Quartulli, Code-Review-1 by Gert Doering


Change subject: multi: do=
n't let compression corrupt queued broadcast packets
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi: don't let compression corru=
pt queued broadcast packets

A broadcast or multicast packet is queued once=
 and shared by all
recipients=2E With compress, compress stub or compress l=
z4 the byte swap
framing rewrites the packet in place, so every recipient a=
fter the
first got it with its first byte replaced by 0xFB=2E In TAP mode t=
his
broke ARP and DHCP broadcasts for all clients but one=2E In TUN mode th=
e
client's kernel rejected the packet, logged as "write to TUN/TAP:
Invalid=
 argument"=2E

When the recipient uses the byte swap, copy a buffer that is=
 still
queued for other recipients before handing it to encrypt_sign()=2E

=
GitHub: closes OpenVPN/openvpn#461
Change-Id: I8d424804372707a23fdc6fe77163=
cffabf72ea00
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-b=
y: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2377
Message-Id: <20261201142809=2E30808-1-ger=
t@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@l=
ists=2Esourceforge=2Enet/msg42300=2Ehtml
Signed-off-by: Gert Doering <gert@=
greenie=2Emuc=2Ede>
---
M src/openvpn/multi=2Ec
1 file changed, 14 insertio=
ns(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/77/2377/3

diff --git a/src/openvpn/multi=2Ec b/src/openvpn=
/multi=2Ec
index 900b5a3=2E=2Ea71a484 100644
--- a/src/openvpn/multi=2Ec
++=
+ b/src/openvpn/multi=2Ec
@@ -3757,6 +3757,20 @@
     {
         unsigned i=
nt pip_flags =3D PIPV4_PASSTOS | PIPV6_ICMP_NOHOST_SERVER;
 
+#ifdef USE_CO=
MP
+        /* the compression byte swap changes the packet in place, so
+ =
        * don't let it touch a buffer that other recipients still have
+   =
      * queued */
+        const struct compress_context *comp =3D item=2Ei=
nstance->context=2Ec2=2Ecomp_context;
+        if (item=2Ebuffer->refcount =
> 1 && comp && (comp->flags & COMP_F_SWAP))
+        {
+            struct =
mbuf_buffer *mb =3D mbuf_alloc_buf(&item=2Ebuffer->buf);
+            mb->f=
lags =3D item=2Ebuffer->flags;
+            mbuf_free_buf(item=2Ebuffer);
+=
            item=2Ebuffer =3D mb;
+        }
+#endif
+
         set_prefix(=
item=2Einstance);
         item=2Einstance->context=2Ec2=2Ebuf =3D item=2Eb=
uffer->buf;
         if (item=2Ebuffer->flags

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
Ge=
rrit-Change-Number: 2377
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antonio@man=
delbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>

--d74VnqGz+Ss=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Gert Doering=2E </p>
<p>Gert Doering <strong>uploaded=
 patch set #3</strong> to the change originally created by R=C4=83zvan Cojo=
caru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?us=
p=3Demail">View Change</a></p><p>The following approvals got outdated and w=
ere removed:
Code-Review+2 by Antonio Quartulli, Code-Review-1 by Gert Doer=
ing</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;">multi: don&#39;t let compression corrupt queued broadc=
ast packets<br><br>A broadcast or multicast packet is queued once and share=
d by all<br>recipients=2E With compress, compress stub or compress lz4 the =
byte swap<br>framing rewrites the packet in place, so every recipient after=
 the<br>first got it with its first byte replaced by 0xFB=2E In TAP mode th=
is<br>broke ARP and DHCP broadcasts for all clients but one=2E In TUN mode =
the<br>client&#39;s kernel rejected the packet, logged as &quot;write to TU=
N/TAP:<br>Invalid argument&quot;=2E<br><br>When the recipient uses the byte=
 swap, copy a buffer that is still<br>queued for other recipients before ha=
nding it to encrypt_sign()=2E<br><br>GitHub: closes OpenVPN/openvpn#461<br>=
Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00<br>Signed-off-by: Razv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Antonio Quartulli &l=
t;antonio@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2377<br>Message-Id: &lt;20261201142809=2E30808-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42300=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/multi=2Ec<br>1 file chang=
ed, 14 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/77/2377/3</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><span>ind=
ex 900b5a3=2E=2Ea71a484 100644</span><br><span>--- a/src/openvpn/multi=2Ec<=
/span><br><span>+++ b/src/openvpn/multi=2Ec</span><br><span>@@ -3757,6 +375=
7,20 @@</span><br><span>     {</span><br><span>         unsigned int pip_fl=
ags =3D PIPV4_PASSTOS | PIPV6_ICMP_NOHOST_SERVER;</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef USE_COMP</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        /* the compression byte=
 swap changes the packet in place, so</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+         * don&#39;t let it touch a buffer that other rec=
ipients still have</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
        * queued */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        const struct compress_context *comp =3D item=2Einstance-&gt;context=
=2Ec2=2Ecomp_context;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        if (item=2Ebuffer-&gt;refcount &gt; 1 &amp;&amp; comp &amp;&amp; =
(comp-&gt;flags &amp; COMP_F_SWAP))</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            struct mbuf_buffer *mb =3D mbuf_alloc_buf(&amp;item=2Ebuf=
fer-&gt;buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      mb-&gt;flags =3D item=2Ebuffer-&gt;flags;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            mbuf_free_buf(item=2Ebuffer);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            item=2Ebuffer=
 =3D mb;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         set_pref=
ix(item=2Einstance);</span><br><span>         item=2Einstance-&gt;context=
=2Ec2=2Ebuf =3D item=2Ebuffer-&gt;buf;</span><br><span>         if (item=2E=
buffer-&gt;flags</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">change 2377</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8d4248043727=
07a23fdc6fe77163cffabf72ea00 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2377 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>

</body></html>
--d74VnqGz+Ss=--


--===============1410216786072006607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1410216786072006607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1410216786072006607==--

