Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546FB606A329
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=k2gWsCF3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IFzjr1v0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EjAFfOu8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cAa5ftBg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K6gsmJoYljbv03BS1eKqdk9hA5P5OiHL9TnGXCUG1Ig=; b=k2gWsCF3qpT6I969GCffVsvcwV
	WiIrgXQUnvgiETVxcP7sz6aK8Yanbbe5Fz0q0oGmB0unOHgGIIIXDUOJs2zzCzl96d8l1BDNWAiMr
	5qELEYYEF6SA8JCd8IsMybKUHsGxMk9J9/USmgp7jy187Tgl1J5KQjkKDYdZZGbKIm0g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdbi8-000000001BT-1rdw;
	Tue, 15 Dec 2026 23:13:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdbi6-000000001BL-2UWH
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 23:13:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PopDl7JCdNWrIz4y5tAwbDUfMgEZaPJ2GT/nKd8zvRg=; b=IFzjr1v0icA+kPmHznN/njMpY0
 t2MMHixBTCZtU09ZkitB26X/Ygu8UOE2lnHwOrnRWodbX2Ml0rVlrwu7RuV/Z5Q+amxOLFokhESdc
 Qh7dplEpLlXOoUeNCHu2WgQnkAeGJzL7Kc3W7IkDlp6ExAHM7/0cpmflytBsMgA/xpms=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PopDl7JCdNWrIz4y5tAwbDUfMgEZaPJ2GT/nKd8zvRg=; b=EjAFfOu8/JJBwj0IFzMWnlIM/h
 7kEPKCA5U27rq4piHkjtZoqWJ5IrXqn3joBDHcZoMLLkvqD5OGoIz3Q2YyrksKPQAAsLzzm1PbcEL
 sKUwhsuAz9+QwySLF5/zUfDa3O1dtQzXC/eSSJSbWkCqPNcR/ZyqknQLay3RjRStnpuc=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdbi5-000000002bo-0fTV for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 23:13:30 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso11854855e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 15:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797376402; x=1797981202; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PopDl7JCdNWrIz4y5tAwbDUfMgEZaPJ2GT/nKd8zvRg=;
 b=cAa5ftBgjRscGyvvaLK5Q0VYiD5luqz7WVNQRvMCGgynYaXyCptNd5jtpIu3KcBB3v
 DFCB42UVvUWW15VNYh4EC/crjZu0nXIhM/kr1ZI4PXiIErGU/b9F33Po5Jcw0/Vyhsti
 gIAQRyJ/dubIf0Ofn3RxGpL3hCLOIU8ISzRVdJ2oEQUyr6FNhZU11iTW80lsLcgrCagU
 x2+7VvD/9uYK1o89cXHmPv2xTpTezD5PY7JWNgdftkd5XuIaWetrCeNIO6MumTwMvlm0
 ePekkwdDLTZDmVy7+jLf37ZTPkwailTp6fqBIRNYAbLTNOh/X/yfoXS8IaU2xKTTsZ+s
 iS/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376402; x=1797981202;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PopDl7JCdNWrIz4y5tAwbDUfMgEZaPJ2GT/nKd8zvRg=;
 b=BeZcjMoGPbSbmgVU1+SVFal2xX5DollIitGflnFjTzbVdgKdgoudW66vQclqTpB9uN
 aNjoPbnUz3iGL3QbToLHyTwBNJClqoZHrZmZnrEfynELDvH+9dl3fawp6SecxL/eKLjr
 7d9kP/Rn8yioCUQBM1YOJ583y2zoeK7LhqsmiuYgwJCm9qS9OVE9i8FzY9WEtALZWJ+u
 7wFWFWZd6+Os04rY/qp0tiRvgv0TyuVYHIfLjK+SpJUZc2IWETAtF9mUI7ynfTrg/y0V
 ubvtQq9wZmEmXHIBLyZS806yuynK14TlKtuSoNKPQ0O2PVFnO4+YwNTJ6g3a4Y7B+kPz
 vKbA==
X-Gm-Message-State: AB4q+uGG1hsIsUv1ffqBttqntYf53ZG9wrsGDks5lXDBUYD3LQZObGZ7
 kOFziSB9POD/6CuGYbHNSWSma5NjPQKSU9gNMWfYW+74iAAwbA7QSh6Euf1IUYXTvjI3R0xKBX8
 +F9FQoH1lYysvVQJcyGYkbuU6sGXVL/jfGdd6M1c2CYDVGeETJhvAMMB8dO2RvmizGy8poPYDF3
 rsiE8gEg==
X-Gm-Gg: AZFdTZdiKj9jU5mDRHEFTBd3KnyXAA1xATThAhqPV9lJ3wxc6Iml62CbyMij0P6Xxpz
 ZEwOO1D5byzUqyBoN1dYPWI4RHNRqMB7SqdSMa7MnJQ+ojdOC77RPWkpejzJ7MXpIbLSFwtIQw7
 zR0rRI2uY7pZIjjjdLlf2HOFcGi0eE8q3FqvS2GL2DUZ4C2yiO/+kyWaXotLDS6cv5n+dhA5iTy
 gObJFW5WNnyaEh4/dQ0p8eLPDVpJFq+m3f7M0Bb01sv+LgyvvN7gxwXPjEAAvQFr/X9Dp2lpeRe
 hxtBh0Et3kEmTG4Sgs5WY59nHTOp9Npaie2EgqqMUc7Sjy6lhTkE+Iyqp6NpCFyaWkDdYMvjLJL
 Mj2PoEAHtFz29U7w9jtngpnAG+kkged51YtZxPpPhuNLDYzeI4jAVP5hdTnz4p9EPLpNHBRbxx2
 HmlD+OF+zomrw/M7fNPAkEq/pjPpnaHUZ87gXqh+xNCjk7qt08DHhJwnC+xcBIJnT0Z1J1FG3pm
 NPTsO3lr4ez6BqRBOfHHVXWhALoSeke3b/bu/kqoxN+ym38nIp506K2yrpslPvIh0htE0ojYFdD
 QJB8eGpIfmj5VXgr3oVH3dHVzAsoavNLu9gGQnrHCPCbgGHAINF2j8unutTYshppnTB7vFnKSx2
 UhNVgmM+OY++wOaCxy9KT7LSrc79B/50dIMW9w1TqMUWLqpRU1wrJfGa2fLKZvoWAGTBMli5NuT
 L1a5L8WDUZyqE4qnefrFDrfW0KHi2GvN394O4iqfuAw7m3CkDw5AGOTws0IeoO
X-Received: by 2002:a05:600c:4e12:b0:4bc:39f8:eaec with SMTP id
 5b1f17b1804b1-4bd936bc2f9mr8524755e9.15.1797376402364; 
 Tue, 15 Dec 2026 15:13:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm111992635e9.2.2026.12.15.15.13.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:13:21 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 23:13:21 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 78e160b6021403a97b3c79f4c3dff39de7670985
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8fc891154525c41839e9739b1d3ceb584fade195-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdbi5-000000002bo-0fTV
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6802426450316531355=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6802426450316531355==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="73bVRupblvU="; charset=UTF-8

--73bVRupblvU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Coj=
ocaru, 

I'd like you to reexamine a change=2E Please visit

    https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail

to look at the new patch=
 set (#5)=2E


Change subject: Check that remote-cert-ku is parsed correctl=
y
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Check that=
 remote-cert-ku is parsed correctly

If an invalid remote-cert-ku was speci=
fied in the configuration, it
could lead to OpenVPN silently ignoring the o=
ption and accepting
remote certificates with any (or no) key usage bits=2E =
Replace the sscanf
call with strtoul and verify that the value makes sense=
=2E

Github: OpenVPN/openvpn/issues/1172
Reported-by: Liheng Ji <jiliheng01=
23@gmail=2Ecom>
Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Signed=
-off-by: Max Fillinger <max@max-fillinger=2Enet>
---
M src/openvpn/options=
=2Ec
1 file changed, 10 insertions(+), 1 deletion(-)


  git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/16/2416/5

diff --git a/src/=
openvpn/options=2Ec b/src/openvpn/options=2Ec
index 05583c6=2E=2Ec8441f1 10=
0644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -7399,7=
 +7399,16 @@
         size_t j;
         for (j =3D 1; j < MAX_PARMS && p[j=
] !=3D NULL; ++j)
         {
-            sscanf(p[j], "%x", &(options->rem=
ote_cert_ku[j - 1]));
+            char *endptr =3D NULL;
+            unsi=
gned long val =3D strtoul(p[j], &endptr, 16);
+
+            /* The value s=
hould be one byte in hexadecimal=2E */
+            if (val =3D=3D 0 || val=
 > 255 || *endptr !=3D '\0')
+            {
+                msg(msglevel, =
"Invalid remote-cert-ku: \"%s\"", p[j]);
+                goto err;
+      =
      }
+            options->remote_cert_ku[j - 1] =3D (unsigned int)val;
=
         }
         if (j =3D=3D 1)
         {

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
G=
errit-Change-Number: 2416
Gerrit-PatchSet: 5
Gerrit-Owner: Max Fillinger <m=
ax@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>

--73bVRupblvU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Max Fillinger <strong>uploaded patch set #5</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?us=
p=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;">Check that remote-cert-ku is pa=
rsed correctly<br><br>If an invalid remote-cert-ku was specified in the con=
figuration, it<br>could lead to OpenVPN silently ignoring the option and ac=
cepting<br>remote certificates with any (or no) key usage bits=2E Replace t=
he sscanf<br>call with strtoul and verify that the value makes sense=2E<br>=
<br>Github: OpenVPN/openvpn/issues/1172<br>Reported-by: Liheng Ji &lt;jilih=
eng0123@gmail=2Ecom&gt;<br>Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8=
f53d<br>Signed-off-by: Max Fillinger &lt;max@max-fillinger=2Enet&gt;<br>---=
<br>M src/openvpn/options=2Ec<br>1 file changed, 10 insertions(+), 1 deleti=
on(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/16/2416/5</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index 05583c6=2E=2Ec8441f1 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -7399,7 +7399,16 @@</span><br><sp=
an>         size_t j;</span><br><span>         for (j =3D 1; j &lt; MAX_PAR=
MS &amp;&amp; p[j] !=3D NULL; ++j)</span><br><span>         {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            sscanf(p[j], &quot;%x&q=
uot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            char *endptr =3D NULL;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            unsigned long val =
=3D strtoul(p[j], &amp;endptr, 16);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         /* The value should be one byte in hexadecimal=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (val =3D=3D 0 || v=
al &gt; 255 || *endptr !=3D &#39;\0&#39;)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                msg(msglevel, &quot;Invalid remote-cert-ku:=
 \&quot;%s\&quot;&quot;, p[j]);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                goto err;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            options-&gt;remote_cert_ku[j - 1] =3D (unsigned int=
)val;</span><br><span>         }</span><br><span>         if (j =3D=3D 1)</=
span><br><span>         {</span><br></pre><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780=
b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;ma=
x@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>

</body></html>
--73bVRupblvU=--


--===============6802426450316531355==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6802426450316531355==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6802426450316531355==--

