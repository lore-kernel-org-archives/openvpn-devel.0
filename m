Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A24A606A684
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GrQmN8R0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bITuClW4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bSRf5x1Z;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g5BKfUDr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dCYqx03wb7LK56ehQYA3ooR0EI4BrYyU5ObOf5MN6b4=; b=GrQmN8R0i/jZiyKSOZedlikEL1
	FnmZPOM4Q0yI+JEPkScjE1k7BP9NrR5dudyUwFsT5X7CP1ZDqq7l9Nazz95/ZCPoJmdTKQD0Kxiqu
	MUP+U5dMfufXg/j4abjzvoy1WIcrk4hOonAXtfMlRrDiwANb1/M6lRZXpldmnJ/d9/so=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTvI-000000007cd-36Kt;
	Fri, 18 Dec 2026 09:06:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTvG-000000007cU-3vQB
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:06:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ec4L0PUZ69XmdAv0ZHnXbO11FvUuTWirYvix7nfJtKo=; b=bITuClW4Mf1l2FyV2SQZRkFxLJ
 sxuJdB3K1kS9quDI+dUb7SYSDxFS1ephCiNpFA3yzW3kYLkXiUGEIxIzglPeC+P4AjEE9wo54BgmC
 2ljI0hoit5tyg/MiGeilGd9vi5ljqYEDRSUYuTYabzRWUryKKczm96iIU0Xdj65yafGs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ec4L0PUZ69XmdAv0ZHnXbO11FvUuTWirYvix7nfJtKo=; b=bSRf5x1ZYSqQZWX59N+Mi4E2cn
 QbZEHFlqF9P2ojWArjnDXouatZdk0LhS2MpK4r9WOckMTqaqxFrqIetj9H2r/pZsjd7iunaTpgrZq
 os0ztalyIwPbyIzAsKiyCcc5k1MreKz60PCGiFICUKZMTx0SUnBl3DSKqwUmTwHhTuGo=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTvB-000000007SR-2qxs for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:06:42 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so16636285e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797584791; x=1798189591; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ec4L0PUZ69XmdAv0ZHnXbO11FvUuTWirYvix7nfJtKo=;
 b=g5BKfUDropi1wQCmW7SrfzG6PCGhbWYl/yGqCnqhxjSqWiSZjGBvqtKIKMCBDFh40t
 haUzrWnQMO/0gWmMQKkIWZkwHhQdbURUSiofqOWRSDG3yNbxsPqTKicFBroB1ri7iISF
 cIO9FrAAAXqY/1GnDEV4h+vU1XLNCOSELR7oNCyODGZa6G2PTX8Co4cSAtSomI8/lsKV
 U+jQHZhkUnuE237FT5lt5PCt4XIyVlZ82CA907juhltTxjW0fuDG3YERohbN54rLLjc2
 qPV3dUUqaFt1Hz/v52k5DGbWWNfGHxBwMI1TuxSSMgPt7eciLU7eoPED9YdhT7DTxx8U
 4Z2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584791; x=1798189591;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ec4L0PUZ69XmdAv0ZHnXbO11FvUuTWirYvix7nfJtKo=;
 b=Q4o28Fk9bw85E69qgurIPka+d8A1DrPkvRdyzgnG8/3RTp8dUCI46JKPRh2u0KSEZK
 iTy1RHj5PcJkD3ABZh3cmnhkezMCrODqvbCb6QpCd4gRpabDyk6Vjg6hLYPtV9M7gaOj
 /E7ctwBDJlZp5Vsdl4sIdbiWJnkeqWiFMfV2i7aMadw+rYPygDOfDwpc/U3Fo+MxRbZV
 DcR/WWUp7ne3L2CMTb4P3JC+qE9wrgiySIrNLp+oBGH9xGSzhXoY82pD6fercRRbu5uT
 Ogh9eM2TS8zNml/yTOvUlSRY6W6peVXPJOksTbYf9vfJSJsV0gemE/15RuJyfkEGtoDc
 gH+w==
X-Gm-Message-State: AB4q+uHROXUnI7416kZBlOxM0PNKmOJZB7HhB2K+28YLcUNnvU71nvAF
 VAaW9OQtmMWwb7GsZrB5JQRzvzIe3XGwAFShcfZA+M2NzWMmkVennquDlX4DgDa+9hjz0CVCWQe
 bVyH4xw4eYqtCNsPSdHv1R0DMJpXwGx6piGPtBoR/yBZRB9tPhb/d+1xF8uXEw/bkXLLl
X-Gm-Gg: AZFdTZeLRWn9L/5jmz+TNQGNecElx9QXtFjd+ei5YHD83dIFBvuXUb7uXoYIH9bqTxx
 gyZJHXjAAZ3Pb0rOQ5VCEPJJ2qZrz5QcqtvPYtAvXDR3fQYsFGvhyMUX/DJG/j+jNhBpUGcm/1C
 A0bOFUbFw04zbiBwXVw9XvM09y1SmR3imia+tdAk8V27zPrp8tKeRwDXa5WPO/rM0KxouImn87K
 SutMrDvJcVKcwiTPpSXZh0A2b4EK/IjexTiA18yDWbppVYm2qX8IC+N1DC2Az1o+bhW7pAdpw18
 oRjszuLocVOQXUcuM4YQQdTfDeiPDwzGEH52HgAz5tszogy83WcccIoGkxvHg6Gtsve4s/AT28D
 PxXodKN/eIyI5qOUtR3hCSrIUYWtlVKYB1yw27O3tZ27sp1g6D3zP/SHf6T/y4absvJPz7agESk
 JvjMlwqpMhtmzXTy4oFmw9Y/2wuqwtGLqppcL+nGkFnIXtVjjN/i5MZI1/1R0DDRQS3Qc9mVRQ2
 jFfh0OKD6oYkdSzXqpmtg94YV7FFkgYQ3S7KRREKHKXtOuxPeg5cFXg4l6NgxQHIYLhJYEgdqVj
 VJudDA5XhHnf43x7tnZVZD0DrcgmY/wXh1FStQ5NR3b8WP4+PSYDAkNbqk2Ra6Y8CjFDTTvvTqa
 P86hL0KwCxrXhViQMCqiiuFatrJagpWN0Uh9C/99xSa3GsicqAiDVGyLYckN5k1qSFoq22rfKbO
 XpgDid4xuZpMFxdEm5L/0tlZUL4aUQQExII6tCNg==
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bd9e0cee8dmr88747255e9.24.1797584790903; 
 Fri, 18 Dec 2026 01:06:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd030cesm267823895e9.0.2026.12.18.01.06.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:06:30 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:06:29 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a
X-Gerrit-Change-Number: 2440
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2440?usp=email>
X-Gerrit-Commit: 1d94ac6d4efe99cde090999ec8df3f233fa04543
In-Reply-To: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
References: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzcyMzk1MDAwLkkzMzU3NWM3OTE4YzA3ZDcxN2FiYzE1MmI1YjJiYWI1ODNhMzE3ODFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a1df4f486545b67cbe6fecc8ff2835e3e4623278-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTvB-000000007SR-2qxs
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_show: Fix a
 sign-conversion warning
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8374725688707238717=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8374725688707238717==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6opRvdnrkvk="; charset=UTF-8

--6opRvdnrkvk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
440?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: options_show: Fix a =
sign-conversion warning
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

options_show: Fix a sign-conversion warning

Trivial one=2E

Cha=
nge-Id: I33575c7918c07d717abc152b5b2bab583a31781a
Signed-off-by: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440
Messag=
e-Id: <20261216070335=2E13068-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42742=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/=
options_show=2Ec
1 file changed, 1 insertion(+), 10 deletions(-)


  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/40/2440/2

diff =
--git a/src/openvpn/options_show=2Ec b/src/openvpn/options_show=2Ec
index a=
f9321d=2E=2E0296fc7 100644
--- a/src/openvpn/options_show=2Ec
+++ b/src/ope=
nvpn/options_show=2Ec
@@ -341,11 +341,6 @@
     }
 }
 
-#if defined(__GNUC_=
_) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnost=
ic ignored "-Wsign-conversion"
-#endif
-
 void
 show_settings(const struct =
options *o)
 {
@@ -560,7 +555,7 @@
         SHOW_INT(verify_hash_depth);
  =
       struct gc_arena gc =3D gc_new();
         const struct verify_hash_l=
ist *hl =3D o->verify_hash;
-        int digest_len =3D
+        const size=
_t digest_len =3D
             (o->verify_hash_algo =3D=3D MD_SHA1) ? SHA_D=
IGEST_LENGTH : SHA256_DIGEST_LENGTH;
         while (hl)
         {
@@ -633=
,8 +628,4 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pr=
agma GCC diagnostic pop
-#endif
-
 #endif /* ifndef ENABLE_SMALL */

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I33575c7918c07d717abc1=
52b5b2bab583a31781a
Gerrit-Change-Number: 2440
Gerrit-PatchSet: 2
Gerrit-Ow=
ner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--6opRvdnrkvk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2440?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">options_show: Fix a sign-conversion warning<br><br>Trivial one=2E<br><b=
r>Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a<br>Signed-off-by: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2440<br>Message-Id: &lt;20261216070335=2E13068-1-gert@greeni=
e=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lis=
ts=2Esourceforge=2Enet/msg42742=2Ehtml<br>Signed-off-by: Gert Doering &lt;g=
ert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options_show=2Ec<br>1 fi=
le changed, 1 insertion(+), 10 deletions(-)<br><br></pre><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/40/2440/2</pre=
><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/openvpn/options_show=2Ec b/src/openvpn/options_show=2E=
c</span><br><span>index af9321d=2E=2E0296fc7 100644</span><br><span>--- a/s=
rc/openvpn/options_show=2Ec</span><br><span>+++ b/src/openvpn/options_show=
=2Ec</span><br><span>@@ -341,11 +341,6 @@</span><br><span>     }</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsig=
n-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#en=
dif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
void</span><br><span> show_settings(const struct options *o)</span><br><spa=
n> {</span><br><span>@@ -560,7 +555,7 @@</span><br><span>         SHOW_INT(=
verify_hash_depth);</span><br><span>         struct gc_arena gc =3D gc_new(=
);</span><br><span>         const struct verify_hash_list *hl =3D o-&gt;ver=
ify_hash;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int =
digest_len =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   const size_t digest_len =3D</span><br><span>             (o-&gt;verify_h=
ash_algo =3D=3D MD_SHA1) ? SHA_DIGEST_LENGTH : SHA256_DIGEST_LENGTH;</span>=
<br><span>         while (hl)</span><br><span>         {</span><br><span>@@=
 -633,8 +628,4 @@</span><br><span> #endif</span><br><span> }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC=
__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span> #endif /* ifndef ENABLE_SMALL */</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail"=
>change 2440</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
40?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2440 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</bod=
y></html>
--6opRvdnrkvk=--


--===============8374725688707238717==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8374725688707238717==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8374725688707238717==--

