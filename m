Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4989606A332
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IN1fgjai;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q2ZYFqj6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O8HN8Cw0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BZMDeqtl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=By/PnTOtZKTE4D69GbRiUbWx6ReinfMTPmoy+qdGz5I=; b=IN1fgjaiBu8/RLaXUc+pHrdvjz
	fNiKJyw49EJ8t8lTVyuCS27BI2nifqvmRZYns55icnfwNAWqnygeiz1pKxFMU7KZ+9km5Q2tvF30q
	j7hv4PLzJJYkrlldOEKd+TyiRCASBkosYviWRsnm78p4TMtREGljn7yriQTLIbHC/nR8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOxR-000000004PM-26aR;
	Tue, 01 Dec 2026 14:35:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYOxP-000000004PD-0blf
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:35:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PGpFvfykj2GMGa94jtNzEyviRRwAUHALJZ57pK+QbYI=; b=Q2ZYFqj6mFlHe3vzC7MCBlqmKn
 GDu+ATp21Nrx02ItS9BznhFT6UPpkrohEXq2Vbwtfnw8MrVTJKNH0HhI7DNch8etJvX8H9dkBtILw
 P9I5wRtn7FDBEvsG9W1EVoSLASHk5RynLwfA5BPoTdhzXSuTE6oDrMTYzuIOgJYOzioo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PGpFvfykj2GMGa94jtNzEyviRRwAUHALJZ57pK+QbYI=; b=O8HN8Cw0YYBzOYH9yVlCpu/8o7
 j3R85e/Idu5ADhiItFgS7TP1j0J4sm94tsJmd50zuxznGB2NYlkQlJ4LZ7bk+TyKHM/ptWYq02Ffk
 v2wcsiugXPZD5m2lmXPaewVfkv3kqQRGqFEzsF2sgSJEVKX4+We+kFQWwsb6/6SFy+dc=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYOxN-000000005Mw-2sgZ for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:35:47 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso58812305e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 06:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796135739; x=1796740539; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PGpFvfykj2GMGa94jtNzEyviRRwAUHALJZ57pK+QbYI=;
 b=BZMDeqtlPNu/4cczL3fa7toMfFFb2Y9hogwZ4gm0DJori397IM11ZPpq+Ol2ydhrnF
 nDY1oESynPPL+9PqtYRIM/y4aACsefCP0OhRO6ENrKQWJAx1qWiuXcwyQSQiVKXn9W2s
 pEir/mYAnFYEPHpPPAjEl0t2lOVXl3txRPrmEWMSR/FSGOe6515XayzWxL2pwu8Z4ZjE
 gAz0dFNgiN+ssLc8fE13i+wF+gw9GshXA/UJI7HcFOuh2m3QWpfUAKAA0lHeSAfc1Mdw
 UbP5eVUo4+AF0cofqjIhZofS2Nh6brT0h3w7m3WUBJOEKkBxjvjkHNRif52fg2ty5mbw
 7q3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135739; x=1796740539;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PGpFvfykj2GMGa94jtNzEyviRRwAUHALJZ57pK+QbYI=;
 b=BEZp375udjugBQSANYZEidKCXb0PJUKeT7gs7efTVvbdsQP86mb6baRjRpIIm5jpyB
 bgAmFKiKX7p1HhNHmf2pBl73htHOgSoIhLh56inNWka3NDV2A2ZUfNaOHpK2hiJ0VMTf
 jT+KUVMm63Xm4T0W76p6s3D9g5lJTclcsl1AUuEl5AJL45hiM+u7hwYAWCQbz9/xMXNB
 u3o9DUT4JJMEhiAu32C483A8w7RGR3TvVEfelisCwMdlzPrN5EMh04y6sM1TdnptqTQX
 IEFKaf+eo+ZNL9+lY88mBGZhvg/8YCcDbT1+gudAoePOdQCUwfna8J8tcaE+YRESJZ3J
 J7wg==
X-Forwarded-Encrypted: i=1;
 AL+hErFixbtziHkzXsUHoAVfqMiNuhZcbRZL85IsmRMVgbVSTw2d7zsXFiVVq0RARnoL8yRKzytzHa1Czm5VwdWQ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9jR/5kMPdXWuz5O0XX6ObIJ+1N/csfKr6+AbYFtJSLtC/HhATW
 xpkaI7+1g43JWD29OUlw+AUYt5OUMMqVxXwSPDHH5IbjwNfViwmOuqZrSNEvAkn7YbEgxaK4/fd
 hXoDt/gLZzwa4/wKC/Vm7T3kerDPG2OkoLUN6MCLHYiwtzBwi9bFIzneGx91pdjvKHO++
X-Gm-Gg: AZFdTZcMxWbpAieUchrIAIvxOB9896odhLwLCPnspy4Rymp3Q22M0tA6jzBeFamkd8M
 UMv4kEmqpZztHVnh21CKsK3cLauziMALfVoAdXy/TjmhPZyqCtL54604nmLWRG/oPP0pRlNBypW
 hxoYK7CnRx2VkP2sk2Y54XeSqexNi89Bh9ZfSHGQWfSDqyE9g2SSbPJx+Fl8ecbhc0PnwVUJQEP
 MEaDXMglaZCtE80sqy51BFcpwaiyirZywi5er3+7huDd2HLUovU/Z9zMVMNt1IK5AJ3YItcPoPs
 BCNqny/LwI8Ok/Tb88DK6Xr8ViPolTXQddiub1HZ3PU9ckzwCjmFFiRtCV8vhc9sxmG3OtNCug1
 NKcNKXiLoWCZtjFfg4hahDjPgkb6/oBHHMCS+FwWYgy5ZYWyPucZHpyUvozQFBopiSj/E4AN1Ci
 KJ2pzoG0TwBWtTuKdre3iMItK1c6iwJ+U9DtCL0RzejSG7lSr9+C2oeiImDylmJJ2NMMLM8rIja
 5Q58yCix5JX0T1zehC2P0EaycQ2uJQyNCfZAQ+OOQGIwh5ecFQ8dqZ+AAASQ6i2c3oBerQ/sLd3
 zvOam2dQ7wtLd735nPQEkQWY5iLdbHLJf7UMITCdHRUlURKOKxfLCYXSjd0jia9gXArqVH0lZxE
 Ze5sPYFt7hQNJGuhE8FE2W0vDp05rYU9EXJlPfBW9ywMeu0M5RO8Z6ui8Et5YrT5ulm2f6JZ1yf
 nARssW7qccnFMnPJ0=
X-Received: by 2002:a05:600c:3547:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bb88809795mr768506985e9.16.1796135738878; 
 Tue, 01 Dec 2026 06:35:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906817ccsm652562025e9.5.2026.12.01.06.35.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:35:37 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 14:35:37 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
X-Gerrit-Change-Number: 2378
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2378?usp=email>
X-Gerrit-Commit: 51040daa9eb0a351ea0bb9f933cd319365674ae2
In-Reply-To: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
References: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk4NjM4MWM5NDkwMDljZjYxOTUyNTU1MDliZDNhOTEzMGNmZTcxNWJhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95600dbf1bbf3b36750b40621b5b6b7aec7749aa-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYOxN-000000005Mw-2sgZ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: vlan: Avoid sign
 conversion warnings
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
Content-Type: multipart/mixed; boundary="===============2261597255692480790=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2261597255692480790==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="o0TWo9A+yrI="; charset=UTF-8

--o0TWo9A+yrI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2378?usp=3Demail )

Change subject: vlan: Avoid sign conversion=
 warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

v=
lan: Avoid sign conversion warnings

Since vid is limited by OPENVPN_8021Q_=
MASK_VID these
casts are always safe=2E They are required since we
use -1 f=
or error reporting=2E

Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba=

Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2378
Message-Id: <20261130173652=2E30889-1-gert@greenie=2Emu=
c=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcef=
orge=2Enet/msg42271=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/vlan=2Ec
1 file changed, 3 insertions(+), 12 delet=
ions(-)




diff --git a/src/openvpn/vlan=2Ec b/src/openvpn/vlan=2Ec
index =
d44dac1=2E=2E02a9bbe 100644
--- a/src/openvpn/vlan=2Ec
+++ b/src/openvpn/vl=
an=2Ec
@@ -56,11 +56,6 @@
         (hdr->pcp_cfi_vid & ~OPENVPN_8021Q_MASK_=
VID) | (htons(vid) & OPENVPN_8021Q_MASK_VID);
 }
 
-#if defined(__GNUC__) |=
| defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic i=
gnored "-Wsign-conversion"
-#endif
-
 /*
  * vlan_decapsulate - remove 802=
=2E1q header and return VID
  *
@@ -110,7 +105,7 @@
         msg(D_VLAN_DEB=
UG, "assuming pvid for frame without vlan-tag, pvid: %u (proto/len 0x%04x)"=
,
             c->options=2Evlan_pvid, ntohs(ethhdr->proto));
 
-        re=
turn c->options=2Evlan_pvid;
+        return (int16_t)c->options=2Evlan_pvi=
d;
     }
 
     /* tagged frame */
@@ -145,7 +140,7 @@
             if (vi=
d =3D=3D 0)
             {
                 /* return the global VID for pr=
iority-tagged frames */
-                return c->options=2Evlan_pvid;
+  =
              return (int16_t)c->options=2Evlan_pvid;
             }
 
    =
         /* here we have a proper VLAN tagged frame: perform decapsulation
=
@@ -167,7 +162,7 @@
             /* restore the inner protocol value */
   =
          ethhdr->proto =3D proto;
 
-            return vid;
+            =
return (int16_t)vid;
     }
 
 drop:
@@ -175,10 +170,6 @@
     return -1;
 =
}
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic po=
p
-#endif
-
 /*
  * vlan_encapsulate - add 802=2E1q header and set the cont=
ext related VID
  *

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2378?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I86381c949009cf6195255509bd3a9130cfe715ba
Gerrit-Change-Number: 2378
Gerrit=
-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>

--o0TWo9A+yrI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2378?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">vlan: Avoid sign conversion warnin=
gs<br><br>Since vid is limited by OPENVPN_8021Q_MASK_VID these<br>casts are=
 always safe=2E They are required since we<br>use -1 for error reporting=2E=
<br><br>Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba<br>Signed-off-=
by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2378<br>Message-Id: &lt;20261130173652=2E30889-1-gert@=
greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-dev=
el@lists=2Esourceforge=2Enet/msg42271=2Ehtml<br>Signed-off-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/vlan=2Ec<br>1 file=
 changed, 3 insertions(+), 12 deletions(-)<br><br></pre>
<pre style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/sr=
c/openvpn/vlan=2Ec b/src/openvpn/vlan=2Ec</span><br><span>index d44dac1=2E=
=2E02a9bbe 100644</span><br><span>--- a/src/openvpn/vlan=2Ec</span><br><spa=
n>+++ b/src/openvpn/vlan=2Ec</span><br><span>@@ -56,11 +56,6 @@</span><br><=
span>         (hdr-&gt;pcp_cfi_vid &amp; ~OPENVPN_8021Q_MASK_VID) | (htons(=
vid) &amp; OPENVPN_8021Q_MASK_VID);</span><br><span> }</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) ||=
 defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#p=
ragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span> /*</span><br><span>  * vlan_d=
ecapsulate - remove 802=2E1q header and return VID</span><br><span>  *</spa=
n><br><span>@@ -110,7 +105,7 @@</span><br><span>         msg(D_VLAN_DEBUG, =
&quot;assuming pvid for frame without vlan-tag, pvid: %u (proto/len 0x%04x)=
&quot;,</span><br><span>             c-&gt;options=2Evlan_pvid, ntohs(ethhd=
r-&gt;proto));</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        return c-&gt;options=2Evlan_pvid;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return (int16_t)c-&gt;options=2Ev=
lan_pvid;</span><br><span>     }</span><br><span> </span><br><span>     /* =
tagged frame */</span><br><span>@@ -145,7 +140,7 @@</span><br><span>       =
      if (vid =3D=3D 0)</span><br><span>             {</span><br><span>    =
             /* return the global VID for priority-tagged frames */</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                return c-&gt;=
options=2Evlan_pvid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                return (int16_t)c-&gt;options=2Evlan_pvid;</span><br><span=
>             }</span><br><span> </span><br><span>             /* here we h=
ave a proper VLAN tagged frame: perform decapsulation</span><br><span>@@ -1=
67,7 +162,7 @@</span><br><span>             /* restore the inner protocol v=
alue */</span><br><span>             ethhdr-&gt;proto =3D proto;</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-            re=
turn vid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  return (int16_t)vid;</span><br><span>     }</span><br><span> </span><br><=
span> drop:</span><br><span>@@ -175,10 +170,6 @@</span><br><span>     retur=
n -1;</span><br><span> }</span><br><span> </span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /*</span><br><span>  * v=
lan_encapsulate - add 802=2E1q header and set the context related VID</span=
><br><span>  *</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail">change 2378</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-=
Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master =
</div>
<div style=3D"display:none"> Gerrit-Change-Id: I86381c949009cf619525=
5509bd3a9130cfe715ba </div>
<div style=3D"display:none"> Gerrit-Change-Numb=
er: 2378 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>

</body></html>
--o0TWo9A+yrI=--


--===============2261597255692480790==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2261597255692480790==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2261597255692480790==--

