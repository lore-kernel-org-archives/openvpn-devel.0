Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9968B606A683
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YKkfXG0d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z0ncRXTU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=d9lB1i9z;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=THgOfFyR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wlZOQZr2EnZZwrM+Ir+DtewXiXpwCo514zNQ0SaWDNs=; b=YKkfXG0daCvnPJCvr0xKFhsJPC
	Dotj1Nz04fWmpoam3/IZ8oH1vuNe5NLmIjIV8lSLiByBX4rMv2HAsDf1Sr+260V95aWy+6QeWyrnp
	CnzyxFg9wzZxCweUoHASaYYx0tDe3ndFfDmeXfEXSPo3SDMWBdlvDY0rcXfQJUXlrdDY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTvG-000000004nj-3Al1;
	Fri, 18 Dec 2026 09:06:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTvF-000000004nS-044x
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:06:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RswXkGFfn611qVxb6UtdaAd93/KM/jzzM3XC/NOZ8rM=; b=Z0ncRXTUDjvUTnDGHbgOONr0VP
 5D45LM6ec6riWWgJGPsUsIKVZBsdPc6s8TtzClkLnh3aTnJiDxBdUo7haAdCkuErXus4JDQ/l2g6s
 OXMNbp82/9EwayAiO8I9QxR/F5maUrqV+Sk2XTK9xdUU8E48NKKUu29i9g0vFuMDTMDI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RswXkGFfn611qVxb6UtdaAd93/KM/jzzM3XC/NOZ8rM=; b=d9lB1i9zkyF92naSabYeMSayey
 S9eEYMYCrxdjyfrULzeF0NI3dc28QfCw9UUaoyhGnCawc2OUK/bJkZIuXmuaCH884ZvIwdUgBZ9y5
 MVYAS1D44DUwAwjPcqcFfeiZdunR8o6/hitjYq+TieWRYj3pg6aT09kIdsbkBvfRQyWo=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTvC-000000007ST-1FQ1 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:06:40 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd999df950so12612915e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797584792; x=1798189592; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RswXkGFfn611qVxb6UtdaAd93/KM/jzzM3XC/NOZ8rM=;
 b=THgOfFyRp4u0R7jGNmRWaYw6gaEL6yJ+AwrbRmqw9GluiUGrz/6TesmiHHw4Ndbqq+
 O8QwF1OihuJosCgzPnvhuMYKnR5TEwiOva18YU1NJqztj2sOqgyWDAS6phbNZJrClabQ
 odgzLyp3Q8/qEZbX9+8Aw+c+tpmoxT3/eNFJXgkGDZzTjO/fbIVfL3JIoxEHwhdLjDfW
 Tw/izo4eGYdN9NEbedbZPZH8x0VAuT+DVKejJA8jIJAWL8zzAgUeZzdfgNy0gDK/FDP0
 dqhHgpTUNJxXkkaE00WxxiKwZolwIZLcZBVRnJl8DOH095esBE1uX7o7R48eikUy/flX
 8oCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584792; x=1798189592;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=RswXkGFfn611qVxb6UtdaAd93/KM/jzzM3XC/NOZ8rM=;
 b=usLA6V+iPH6VLiPj0JHCxlkxFUhnZq4dFr/1W/mIQ+J9OYPq7u+Sc+eTVIrujbssST
 xN7snUG4MjLcRpFTxccq2jwVpqmef0owTwPvKQNmn9st1DQxLUVz9EKRwMNmBrU10hP2
 tFW8bEguV+l+JcM9wvSLHQ1dsJjCN+wvqkI/zxHdJvPAYwJW/PI3YuDvaWPj/Ny4MjV6
 VatjKTG0sIYOVNAc/i7hE+iahqPb4wYQjpKK1b1LNgwdRG5Y1mA2iDzk0Z1rnewA/4KL
 weUWmOiEPj1NRTqZ5B04AkUpNGHCJuE9VGeHjmmssmxeC7INAKiumsSKx11MW/YJYFpd
 c1FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEh/SKSGGUOZjX8Fy/zhmBaLjTS9/asD32Vo4OfHiJTQImenmJd6EGVF9nYw/W5DsBsClhaBrCY8FMeLlOF@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGOpCK4i8jxgP7c+5TaLVWZKUOkGu7PV+2OaV5VTDzB4NiiyutY
 QTEgmnU7HMS18tJT7u0D+Pu+w9wgT4rtxcDEI7jrzxYlG0urMuqguh+9sJ69PEUXlnUQ4fb8Cod
 9hxfFcGTz0eWidrcUpQeSrYL97v5lVqWQbLoOvtcZPeAvHQPMKgsRmbPvkeyLVRUFK8PA
X-Gm-Gg: AZFdTZdFq0yPiWG4CcnKcEqo+LWRUP7RTMmDa2IxBU8B0Eq+LIsLLhWt9h9gZ2oXxRi
 bwnhumwvwriGL6UVfsfQ8U4zu6oE/1sTmw2ZwOni+mxlK7BuaQVOfOlHxykUaomRxuk/c7G7m8t
 x1MTTnOLSMfKqPsuonujH1UR97VUW6ovSgppCN9DzulQ0QVRQEPDwaSqOi9vu/H8bnsjAD9pqG1
 J2hSIlN/Yvt1Y7m8aVSTjKdVkdckBvBMSk83Z654d5hkkhkUIOb0AJ+DoTb+mM5JuwHf13w+KSi
 1n2mtB1k2DQ6h3XdQkAMgd7CV+q2NMZhI55meSjRutkdYNxkEttbX82kG5lCwyLXXqaQonFyOnK
 GJSkukaeLm9g1qVl6i0skV/vPOq3zARxq7ud3cz0o57gDgTh59inNd3XXkAL4MKF0Gl0Io/b/3e
 WQHR1fBVHfG3pzGbe99ra6g82vQBRnRITyJ+eP+hlMwjF9aB/hEc6HO6Q5sTMgAgbrTixaD6HxL
 JoiuS2zr5RDlCotR3ulwCxBYErxyb8zbR2R28aui8bhKsI+AT5/bQw+BFZ2cahMoK3ghYfq0swE
 F5sNzCu/EGYn8p8IC9mmgN6uTwg6RH5cArUSilee4M0xZ9tVSfBl7b9JW9HHUhsQOsphfPYTfO1
 cyfNzalvIUlBtmd8cHKYB+Tgq5kVqKybg991Q8n80zEF79KX2lmR+aUjZcAPjkc3DjsE7CNRKQw
 reeFDPFAPplleaWnkE1QAM2c3V2FxU+ADJ5Shl5g==
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id
 5b1f17b1804b1-4bd9e0b0e2dmr75353595e9.9.1797584791575; 
 Fri, 18 Dec 2026 01:06:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7dbb6sm266419015e9.1.2026.12.18.01.06.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:06:31 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:06:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a
X-Gerrit-Change-Number: 2440
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2440?usp=email>
X-Gerrit-Commit: 1d94ac6d4efe99cde090999ec8df3f233fa04543
In-Reply-To: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
References: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzcyMzk1MDAwLkkzMzU3NWM3OTE4YzA3ZDcxN2FiYzE1MmI1YjJiYWI1ODNhMzE3ODFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a1df4f486545b67cbe6fecc8ff2835e3e4623278-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTvC-000000007ST-1FQ1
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2786218188854350432=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2786218188854350432==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QKLVCns6X4Y="; charset=UTF-8

--QKLVCns6X4Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2440?usp=3Demail )

Change subject: options_show: Fix a sign-co=
nversion warning
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

options_show: Fix a sign-conversion warning

Trivial one=2E

Change-Id=
: I33575c7918c07d717abc152b5b2bab583a31781a
Signed-off-by: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440
Message-Id: =
<20261216070335=2E13068-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-=
archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42742=2Ehtml
Signe=
d-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/options_=
show=2Ec
1 file changed, 1 insertion(+), 10 deletions(-)




diff --git a/s=
rc/openvpn/options_show=2Ec b/src/openvpn/options_show=2Ec
index af9321d=2E=
=2E0296fc7 100644
--- a/src/openvpn/options_show=2Ec
+++ b/src/openvpn/opti=
ons_show=2Ec
@@ -341,11 +341,6 @@
     }
 }
 
-#if defined(__GNUC__) || def=
ined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignore=
d "-Wsign-conversion"
-#endif
-
 void
 show_settings(const struct options *=
o)
 {
@@ -560,7 +555,7 @@
         SHOW_INT(verify_hash_depth);
         st=
ruct gc_arena gc =3D gc_new();
         const struct verify_hash_list *hl =
=3D o->verify_hash;
-        int digest_len =3D
+        const size_t diges=
t_len =3D
             (o->verify_hash_algo =3D=3D MD_SHA1) ? SHA_DIGEST_LE=
NGTH : SHA256_DIGEST_LENGTH;
         while (hl)
         {
@@ -633,8 +628,=
4 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC=
 diagnostic pop
-#endif
-
 #endif /* ifndef ENABLE_SMALL */

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a=
31781a
Gerrit-Change-Number: 2440
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--QKLVCns6X4Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2440?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">options_show: Fix a sign-conversio=
n warning<br><br>Trivial one=2E<br><br>Change-Id: I33575c7918c07d717abc152b=
5b2bab583a31781a<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Ge=
rrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440<br>Message-Id: &l=
t;20261216070335=2E13068-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42742=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/options_show=2Ec<br>1 file changed, 1 insertion(+), 10 delet=
ions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/src/openvpn/options_show=2Ec b/src/op=
envpn/options_show=2Ec</span><br><span>index af9321d=2E=2E0296fc7 100644</s=
pan><br><span>--- a/src/openvpn/options_show=2Ec</span><br><span>+++ b/src/=
openvpn/options_show=2Ec</span><br><span>@@ -341,11 +341,6 @@</span><br><sp=
an>     }</span><br><span> }</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic=
 ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span> void</span><br><span> show_settings(const struct option=
s *o)</span><br><span> {</span><br><span>@@ -560,7 +555,7 @@</span><br><spa=
n>         SHOW_INT(verify_hash_depth);</span><br><span>         struct gc_=
arena gc =3D gc_new();</span><br><span>         const struct verify_hash_li=
st *hl =3D o-&gt;verify_hash;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        int digest_len =3D</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        const size_t digest_len =3D</span><br><span>        =
     (o-&gt;verify_hash_algo =3D=3D MD_SHA1) ? SHA_DIGEST_LENGTH : SHA256_D=
IGEST_LENGTH;</span><br><span>         while (hl)</span><br><span>         =
{</span><br><span>@@ -633,8 +628,4 @@</span><br><span> #endif</span><br><sp=
an> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span> #endif /* ifndef ENABLE_SMALL */</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2440?usp=3Demail">change 2440</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2440?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2440 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>

</body></html>
--QKLVCns6X4Y=--


--===============2786218188854350432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2786218188854350432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2786218188854350432==--

