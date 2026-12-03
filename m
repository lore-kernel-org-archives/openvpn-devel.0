Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091A2606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TxmzJMfX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DtK74wWK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FILFFCaq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Vk+AvAi0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=JIjMDqrBUuaJmwj1X12ej48+sOCjAf4oP457tNVnKnU=; b=TxmzJMfXUKE/6z8miXdX/jmnnh
	SsYq8Xy47jRXOiWHb9gAvGAhuCLnQluOv2A371fnzbMqHmg1ER2glT+H6tdtASSQw5I5Xvr5mbVdT
	I98jz2b1HQcBUwifTpW66bWG8aBoB/WFGlAL6f3r5fizN8eH1VYjGM+ZATRMXfPlzUNE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ28V-000000007Z4-1tlb;
	Thu, 03 Dec 2026 08:25:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ28T-000000007Yy-3l1r
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 08:25:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gJmm4xgvAeEmObK6b1Wen2oCnkbQnnxyYI4+S6fhgqY=; b=DtK74wWKFTlXLjYAgJbC8XitmV
 J60toYx+pO9kPSDKQL5XJys4I42K5/3/mpDUZ808X9AC8qn4gwwrrc483sIhBuICjqenU+5sdXQks
 FN/60cbKDHZAxc3fLyTkRdn+9il7K2KxrS4/NMMuvrsRLy7LephNsZzbP3OJwT2dfB84=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gJmm4xgvAeEmObK6b1Wen2oCnkbQnnxyYI4+S6fhgqY=; b=FILFFCaqrcwcz3cEcUEV4VvPre
 A4O5qmLTOJSsEgz9l/BmCC55Ui9LJC8pBRU2W2PfaIetvFLUI/WT2Z610A+FqOxnsxv1GxrYkFglo
 DLZGcySu3XLvxYjfMKat5AkljzYZuzWAX+ZEQ28HPcB4WOEN7+M6CCb/k3ATTcTFL9Kg=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ28R-000000001iG-3s2j for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 08:25:49 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so13337654f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 00:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796286341; x=1796891141; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gJmm4xgvAeEmObK6b1Wen2oCnkbQnnxyYI4+S6fhgqY=;
 b=Vk+AvAi0dlBcGUUnCVpEZ+BFgSEm3qEoeh3oLK9JgeV8WKRZmZ/s+8gM9y3Wb6ovcB
 FIA0Hu/VRm+4WpxR9gsTGHHKxVvPB6SrIopt4Nk0G6/ESXTJ+E/6LD1OFEQaT3xfHeLx
 sO6vbdsBWj3OFg95iCzA7QPf0CeLJo8J3Hj7Hdc30ySyz5iT3JeTWATPC6E7Sh3eKtPe
 BEpsNAJJbxzCv0LXL+XWHYXavEJPcQbImnPPXAgE7UX3S0ou6aLQuTtNo52B4TlJ7uNk
 J8HvyBwfEzlSCwhzdSxkcYkz4DsznAkAwLWc2dzDOwnFsuXQpc6pNAffIbNGHFb1wMmO
 awOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796286341; x=1796891141;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gJmm4xgvAeEmObK6b1Wen2oCnkbQnnxyYI4+S6fhgqY=;
 b=mucqJfQPFkyjeanu8aOKJMe5voPqxwPk5/oOuqs67PowLJJqlXjIdrVZj1AVMzzVzA
 c1nL33ycJF0Ge9yR86zeYG6RnCt3dgdRUJ1Q8d6EBb3hRKye/FIk2qSsjviP6pu6i8wo
 Dx2TKO+gwPvWZAO4wryzhjdr7tIv6rsC6IOAWyCwWeUAXcVrrf+Sq2KMra4iyFMC3Lt5
 nG2gSll/buN1knnRsiJNpDtrR3uG/WHuiITq9CKBmi/wvZ7d9QrQmNupF5wZN9tenRoz
 VowVGKCrg22SzcIKDJu/DK4beDwPeF3XPlFALdy5w57suOeC95xbRq7cAT73N+RRajKf
 2zqw==
X-Gm-Message-State: APuU4Z/UMa2FGy7B8LJ4oAZqEka4t2zRzKdPnmUaGcj9uCAofchuAwNv
 mtNVbJdTdAxo4bnpRUWlHWRwS6FWIC/gHCwehRQAxegRx4jBzUGNnOaeGZ6ah+0hBQpJtTnNbCR
 J5MKHM7htNlXv/rRoXqInOQte4MnFKP7yN02ydmySv9MivFuKwjqc4SCD4PT28mbjPsVAfvgid0
 ikerrVug==
X-Gm-Gg: AZFdTZcFnTuWgJzJICeSLyCp9bBCw6XOmxJdmxgSMPO0fzEA/IFUhScC7sDbOTUC+yW
 Te4d0xQTD6/GpQlYSLHPTu1Ofjr+Px00oslXMPF3uAZS4NnA3i8eODf2i9smI1gGR6bfdoLmmVS
 poAA7ztzSaki02K8Gsul5EjSZRK743bh35B5gXfg1jJFyWzQ889utI21kofzXwliuY4Ns0dJVTP
 COL697vuZNhu7vgbDJ6HxEFpnsQZ4rhPSn+75xegM5YAyBymbGrMOxeFk4Q0SSmfei5h8YXTkyg
 R8gsG72+L+qWtI+XEbFf0gopriSuqJIRvPPpFyQ1EKZDvg+OmSaAr8WiGuK+erQHwe/rpNiOtou
 8MR1sdHtAAxTDCTc6cNdEPY+3xpbt4VXoCBXRo7M0P0hNF1tsFvdqDxmAWT/CaknllWL7z+URRb
 NMOCp/20vmkiGguQTaxDZBt7ITzIjpYIYC2HvQ7xc1lntzAqchz02Fe3Bf2jfOgeBVmUog9jBnI
 YsMvMPFm1jEuokCQWLDuWY05A1gv5HmjKK9CzBHTvjxPJRf8KCQ7V/Er8DbkagfsuWUwD5K98Ma
 PipfR/qxH6pHOhiOpuCw+44/R07yw3FV0u7xHb4jheLS7bMwYVKN3h27kskzFh6fJtTwmrJKqK/
 cXgcqN69OexwvW2Gwg5aTTiazAm7hQ0aXd/DGt+/G07IW/JHJsbuXaTt+ZMFeMon5Cq8EMpzNmo
 VCUT3X098vGqRvvg==
X-Received: by 2002:adf:e011:0:10b0:48d:f99d:a0d2 with SMTP id
 ffacd0b85a97d-4abb2168f53mr60659189f8f.15.1796286341152; 
 Thu, 03 Dec 2026 00:25:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d55sm81744521f8f.5.2026.12.03.00.25.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 00:25:40 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 08:25:40 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
X-Gerrit-Change-Number: 2401
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2401?usp=email>
X-Gerrit-Commit: 09622d8b368b1e25b225c258f2a466bcdc9e8770
References: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg2MzM4MDAwLkk0N2UxMzMxNDdiOGFkNzQxODhmYjIyNmE4ZjIwMGUwNWMwY2VkYmUwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d6e3540ed13c7eed029f3f07fa3ba2fc41f07670-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ28R-000000001iG-3s2j
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: reject
 --hand-window 0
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
Content-Type: multipart/mixed; boundary="===============3223922490417661609=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3223922490417661609==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MFCANvL8G+o="; charset=UTF-8

--MFCANvL8G+o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2401?usp=3Demail

to review the following change=2E
=


Change subject: options: reject --hand-window 0
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: reject --hand-window 0

--ha=
nd-window was parsed with positive_atoi(), which accepts 0=2E A UDP
server =
then divided by zero in calculate_session_id_hmac() when the
first client r=
eset arrived, and no handshake could complete within 0
seconds anyway=2E

R=
equire a value of at least 1, like --tls-timeout=2E

Change-Id: I47e133147b=
8ad74188fb226a8f200e05c0cedbe0
Signed-off-by: Razvan Cojocaru <razvanc@mail=
box=2Eorg>
---
M src/openvpn/options=2Ec
1 file changed, 4 insertions(+), 1=
 deletion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/01/2401/1

diff --git a/src/openvpn/options=2Ec b/src/openvpn/optio=
ns=2Ec
index 1e0b4d8=2E=2E5997247 100644
--- a/src/openvpn/options=2Ec
+++ =
b/src/openvpn/options=2Ec
@@ -7494,7 +7494,10 @@
     else if (streq(p[0], =
"hand-window") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_TL=
S_PARMS);
-        options->handshake_window =3D positive_atoi(p[1], msglev=
el);
+        if (!atoi_constrained(p[1], &options->handshake_window, p[0],=
 1, INT_MAX, msglevel))
+        {
+            goto err;
+        }
     }=

     else if (streq(p[0], "tran-window") && p[1] && !p[2])
     {

-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I47e133147b8ad74188fb226a=
8f200e05c0cedbe0
Gerrit-Change-Number: 2401
Gerrit-PatchSet: 1
Gerrit-Owner=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--MFCANvL8G+o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">options: reject --hand-window 0<br><br>--hand-window wa=
s parsed with positive_atoi(), which accepts 0=2E A UDP<br>server then divi=
ded by zero in calculate_session_id_hmac() when the<br>first client reset a=
rrived, and no handshake could complete within 0<br>seconds anyway=2E<br><b=
r>Require a value of at least 1, like --tls-timeout=2E<br><br>Change-Id: I4=
7e133147b8ad74188fb226a8f200e05c0cedbe0<br>Signed-off-by: Razvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 file =
changed, 4 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/2401/1</pre><pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><s=
pan>index 1e0b4d8=2E=2E5997247 100644</span><br><span>--- a/src/openvpn/opt=
ions=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -=
7494,7 +7494,10 @@</span><br><span>     else if (streq(p[0], &quot;hand-win=
dow&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><=
br><span>         VERIFY_PERMISSION(OPT_P_TLS_PARMS);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        options-&gt;handshake_window =3D po=
sitive_atoi(p[1], msglevel);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (!atoi_constrained(p[1], &amp;options-&gt;handshake_win=
dow, p[0], 1, INT_MAX, msglevel))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            goto err;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        }</span><br><span>     }</span><br><span>     else if (streq(=
p[0], &quot;tran-window&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br>=
<span>     {</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2401?usp=3Demail">change 2401</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I47e133147b8ad74188f=
b226a8f200e05c0cedbe0 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2401 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--MFCANvL8G+o=--


--===============3223922490417661609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3223922490417661609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3223922490417661609==--

