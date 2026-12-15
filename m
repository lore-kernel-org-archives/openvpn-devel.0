Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907A8606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HZAlF2lZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fEsPVapG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AQ3tkomC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Zp6loPyv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rEFHikZRUUPiVD+mFCAPN85qUMxlj6EYU+ZAlskBbGw=; b=HZAlF2lZoctWBLPFIpuFD50CWE
	nSPgFnfqL5GB54AYEPIhXuUygiEEyvU/GFnKnCmT0k1g+b1UKRfkGFOtKx+N0lQBChMVLd0isjlFg
	85gKC6y743TpAVfd6Vc9elz55zwJWALeOote5DFjtLvncbfNM4Jz98BtxEAi0Lbtc82s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZ63-000000005mg-3kqH;
	Tue, 15 Dec 2026 20:26:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZ5v-000000005mJ-2TyN
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:25:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lzarH4+KRRJXUYJCqX4Hwo6kBCCsqbgmFYYvW25hmtw=; b=fEsPVapG1PZFmQNlwik2sm6XkV
 XfhFCOJyEa43of4k/+RSiLRx+Qx1zrr0b8/K1FyGmJ63giRxH4bYlab8diUsASiyDIPWMDGXnDBlE
 fF0Y7WUI8BQaE5JQhAnJgQRj+0xiuueMkCyVbx7s5MrA6OITHzx/7dUIgrYpRvftSqB4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lzarH4+KRRJXUYJCqX4Hwo6kBCCsqbgmFYYvW25hmtw=; b=AQ3tkomCnaYwnrO6oMyntdfzNG
 JPHksPyz8PelmLsgZEIl6NkopVAOkDwl8Gea1Vb5VvDUYm/cg3IPgleQJoup4j1oaR6ZL8u8IMa0j
 /Q5B65kMEIZvYk3Wtr5x5UOy5oIVVv7+PVrA+TF+ezNl8Lv+0jcjAlWn6cbmwh2lVrGs=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZ5u-000000006M5-02tI for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:25:55 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so11546305e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797366347; x=1797971147; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lzarH4+KRRJXUYJCqX4Hwo6kBCCsqbgmFYYvW25hmtw=;
 b=Zp6loPyvdNFnbPOJGlrIDv9+vd/TDv9VE0Ur0a7f5/vsv4nftKgHV6QQk318QebcfA
 FmijgDWu9LwuRAwjUYDQOR/MdSeJz2ftzSdw3tOcIoluKgeqYD3VZDAg6XpUyBPzIlJ6
 5CNOKyfD0a15UGTuPLjfFzEddkjABGJ6d0HKBU6OQznEywg5v6c/D7vHcI6Zc+0zOYSk
 yHd1h4uiS87s+wrnDqrhJsRrSC0U8X7RK6QG2LR/h+aKbMDJeFUxddIQGVjb0GnpxkJc
 DN/etIUgzTO2uKicQtMVd7J3r7HAxrXnPYWi05OFjy52Rn9WzKDBWX+PEo6XVDgrcVSV
 reew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366347; x=1797971147;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lzarH4+KRRJXUYJCqX4Hwo6kBCCsqbgmFYYvW25hmtw=;
 b=n9QObfNA+rGANtrfGjSWadaFyI8UjxG/Fw/5htOChledTmFhwxdVTrnEHYvDzXxqgE
 +b8P2QbXzgJTliCIl8IeJUE4WeK/KwyG25e2xyam+8XKoLdP+GRysPNurbkvea2k/LN+
 JSkBVdxNBqYUPJ2x74ornAap9oPTvKAtZ6lRu8snAqdcAGnuIQQao74RPv4qR/0Xs9aI
 bx1PjnX8BBslhRpZOc3eBriAr9murVBZyZYWwOa9pvpUAAJWBxH7ZRX01pXrTnn26Kst
 em7oMHi8iQ9q6k//Q9NRRypT18rU1LYOK02Evhf/350OcH39pO5fLDo1tJVxHleU9a9k
 khSw==
X-Gm-Message-State: AB4q+uGst5fyY0u/WNb0pSjPg8qbuI2t65OStsjiOG1kh/6GdFr8fEEn
 PhB32411YjL2rzpRFbIqz+pGfe0Ky2DF8116hMSXzjdKPg1YVhYYWrlaPgyWdW2zlJzONbOHRwn
 +5GxqeHnlMfeuDcQ/DdbisYhKYaW7hGWPj2p4hvWADj9LUzp1Mm1QJwyI6u/3/UL4irEQ
X-Gm-Gg: AZFdTZfW7Tz77HJ7HUPcvF9cswqjd0wDq0P9H+fOx4Gav9BL0QAFzeIH9y8+s6FnlxH
 jnBdYnZNYme1/+2haGJEV2avaEUnqAngi6eU1Npx2fFoSg4Lal5tNof9ATwAWFxph8OllwdFMaz
 3Pw33WBK95Dzi1yMCoffDWtlbVkTReg5WgK7JYKFdyE0KUk2oCHh04MqRNQazA84cNVKG9OkoYo
 dTrUtVbwMkyqIE6ywvo7CiA3vywWe1pIlhMKmLUyeO/6gZrLr/ZLbGc/7oVHBVMzlT2cu3tOPpQ
 j4zuqDWz4H2xqD6FZcEctEscxBkcQVtE2UTfXrVl4elBcfX+pTydcW9f25KgN19QbMudKc03F8u
 ZJYGoVx+a3e0z8r9GI+FAnDTKdDqep+lZd8R3/pdrXxWsU/RlNWQb/dVvXnbqF4uhEaAi7TkQhx
 FphRF6c251Xa5f5ZOMv22jZWkDPpJkpaTIPWonHqVXEEPC9tiAn0wK1z81jwh+sRGbSstibC7HY
 k0dok5QRe5AflJkG9TVkQfqs9xPnGxOlt18FBU8jw0yMY9KL/Ad96QMaGWwEx3F8NQTkWFCXTJN
 tPiSmQa/X6YZFF/LU+8M1BomtgvEab34+b0YgUddEjm7TWvJOOjtOPL/djP358ODWmI94CUE4xv
 EZpNxSEohY/ASmojC7kGtU6/u2ZY5CDaH7XzFfmdz9Z8x0OQZhl//e6V9mLWmRbGmXC6GvqH65h
 gz3x+VipKOtomiHusSqvXgYDcer7RvEsfZMZ2LNgA=
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bd936b9fcbmr1730925e9.22.1797366346935; 
 Tue, 15 Dec 2026 12:25:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd31e9sm81063045e9.14.2026.12.15.12.25.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:25:46 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:25:45 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 13496c113eb6ae4bdd4513bad95f2a70428486dd
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <113426512a03fc462557f7c3186cc6a3dec02259-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZ5u-000000006M5-02tI
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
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
Content-Type: multipart/mixed; boundary="===============2434737266650013642=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2434737266650013642==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="o0zH4jE5F8k="; charset=UTF-8

--o0zH4jE5F8k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Max =
Fillinger, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, =
R=C4=83zvan Cojocaru, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail

to look a=
t the new patch set (#2)=2E

The following approvals got outdated and were =
removed:
Code-Review-1 by Frank Lichtenheld, Code-Review-1 by R=C4=83zvan C=
ojocaru


Change subject: Check sscanf return values for remote-cert-ku
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Check sscanf ret=
urn values for remote-cert-ku

If an invalid remote-cert-ku was specified i=
n the configuration, it
could lead to OpenVPN silently ignoring the option =
and accepting
remote certificates with any (or no) key usage bits=2E Replac=
e the sscanf
call with strtoul and verify that the value makes sense=2E

Gi=
thub: OpenVPN/openvpn/issues/1172
Reported-by: Liheng Ji <jiliheng0123@gmai=
l=2Ecom>
Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Signed-off-by=
: Max Fillinger <max@max-fillinger=2Enet>
---
M src/openvpn/options=2Ec
1 f=
ile changed, 9 insertions(+), 1 deletion(-)


  git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/16/2416/2

diff --git a/src/openvpn/o=
ptions=2Ec b/src/openvpn/options=2Ec
index 05583c6=2E=2E9478e6f 100644
--- =
a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -7399,7 +7399,15=
 @@
         size_t j;
         for (j =3D 1; j < MAX_PARMS && p[j] !=3D NU=
LL; ++j)
         {
-            sscanf(p[j], "%x", &(options->remote_cert_=
ku[j - 1]));
+            char *endptr =3D NULL;
+            unsigned long=
 val =3D strtoul(p[j], &endptr, 16);
+
+            /* The value should be =
one byte in hexadecimal=2E */
+            if (val <=3D 0 || val > 255 || *=
endptr !=3D '\0')
+            {
+                msg(msglevel, "Invalid re=
mote-cert-ku: \"%s\"", p[j]);
+            }
+            options->remote_c=
ert_ku[j - 1] =3D (unsigned int)val;
         }
         if (j =3D=3D 1)
  =
       {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/241=
6?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatc=
hset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b=
2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-Patch=
Set: 2
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichten=
held <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-=
Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>

--o0zH4jE5F8k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Max Fillinger, R=C4=
=83zvan Cojocaru=2E </p>
<p>Max Fillinger <strong>uploaded patch set #2</st=
rong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2416?usp=3Demail">View Change</a></p><p>The following approvals go=
t outdated and were removed:
Code-Review-1 by Frank Lichtenheld, Code-Revie=
w-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">Check sscanf return values for=
 remote-cert-ku<br><br>If an invalid remote-cert-ku was specified in the co=
nfiguration, it<br>could lead to OpenVPN silently ignoring the option and a=
ccepting<br>remote certificates with any (or no) key usage bits=2E Replace =
the sscanf<br>call with strtoul and verify that the value makes sense=2E<br=
><br>Github: OpenVPN/openvpn/issues/1172<br>Reported-by: Liheng Ji &lt;jili=
heng0123@gmail=2Ecom&gt;<br>Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c=
8f53d<br>Signed-off-by: Max Fillinger &lt;max@max-fillinger=2Enet&gt;<br>--=
-<br>M src/openvpn/options=2Ec<br>1 file changed, 9 insertions(+), 1 deleti=
on(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/16/2416/2</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index 05583c6=2E=2E9478e6f 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -7399,7 +7399,15 @@</span><br><sp=
an>         size_t j;</span><br><span>         for (j =3D 1; j &lt; MAX_PAR=
MS &amp;&amp; p[j] !=3D NULL; ++j)</span><br><span>         {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            sscanf(p[j], &quot;%x&q=
uot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            char *endptr =3D NULL;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            unsigned long val =
=3D strtoul(p[j], &amp;endptr, 16);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         /* The value should be one byte in hexadecimal=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (val &lt;=3D 0 || =
val &gt; 255 || *endptr !=3D &#39;\0&#39;)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                msg(msglevel, &quot;Invalid remote-cert-ku=
: \&quot;%s\&quot;&quot;, p[j]);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            options-&gt;remote_cert_ku[j - 1] =3D (unsigned int)val;=
</span><br><span>         }</span><br><span>         if (j =3D=3D 1)</span>=
<br><span>         {</span><br></pre><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none=
"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branc=
h: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d3=
3d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-C=
hange-Number: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 <=
/div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-=
fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Max Fillinger &lt;max@max-fillinge=
r=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt; </div>

</body></html>
--o0zH4jE5F8k=--


--===============2434737266650013642==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2434737266650013642==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2434737266650013642==--

