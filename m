Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FA7606A32E
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i7t61dM3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Mmb/pAdJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F7Uks0j1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YyBTodoi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=VfwO3dIDXV6LI/J9bsnXPwFX4CuV8F4rWzaIdMGxi7g=; b=i7t61dM3Nq6QJVKk+QuDvRSyV+
	IQo8gTJmILKNnShzuomjW4sa6vGptP8LqKaE6LX98TUGjp/42k0r0kTQ01eKbFxV6JhwIh5z0rhF1
	QDNGRf5pGJEcPnxo40v2BPN0CxRXE9T7w09hMCjrgVdEfIpYJcDL9LMpoMVsvkiQjs/w=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdvxd-000000001Zm-3w0s;
	Wed, 16 Dec 2026 20:50:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdvxc-000000001Zf-3EP4
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 20:50:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LO9ftuvAIiCwm0PWhdHUiit6Cr5yDKn1jkm8z1WFBrk=; b=Mmb/pAdJxA7xsLaspBmXoX8qAU
 R/Y+H9K3WvGb2ZbQvF0uNwU8GA1VFZNZzW6uSXB+oivauw4rfNuari9nRyhB95CQdOD5BV86eCckR
 OWuGKBFV/SoKT5kW4NqcIFTIYdruK6EbjNZNZ5/1mtpAtfhVlenA2seW/cUVxe4cm4u8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LO9ftuvAIiCwm0PWhdHUiit6Cr5yDKn1jkm8z1WFBrk=; b=F7Uks0j1mx6AePg+EbskQC6EPb
 Ebi6Myru5zlnA52TzJWF2NkJay1hIHHTHFDX4rucIcdtvp6VOoKNWoqD+M48w4v2khyBwvFrQdysd
 HxSx96ZGZiV+om6bnvmMYNPuBYg2uKi61S6mzn/3rvfrMc4Vi9B6ah3L+7QnRhTEXy0c=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdvxZ-000000002Tm-45KP for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 20:50:52 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1830143f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 12:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797454243; x=1798059043; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LO9ftuvAIiCwm0PWhdHUiit6Cr5yDKn1jkm8z1WFBrk=;
 b=YyBTodoiY8FjKgZxuFeg5PuHZn0/dMYDuS5odM0DDi9k4zLePuW1dq0kDOTJLZXEh7
 ca9M1Vfi6USJj5VyCRX5CJFuRQj33OhvVYVmWMjmCfYRYHKXYB5klUGhdxrlXstGqseb
 KtJ9k7tkgBcZi7BAGfhXgqi0mGeel0MXz395IkYPd4Dj161uRzHjEdRHKXn5UZIjGeRG
 ZYgzNUvDj2NI1XVlyX3iQ8P+GJFcakChhvgE3ErHfeB2wbmCGK0pkfog7ACSsZQxGrW9
 I7gnZOhpFZlgKIacUVKV9ChbQyj9TCDiD+IFxIcwnVVthRvg64iS27TlcB/O0EIR38zr
 rJxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454243; x=1798059043;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LO9ftuvAIiCwm0PWhdHUiit6Cr5yDKn1jkm8z1WFBrk=;
 b=koqLOvzPmJhK9GyrcGlb0X99cPA6AZKQIgvjAPwJmJUVHIhDY5wQvvlKPc/4kiYaUI
 J3kIO9vCiPptJdBORISiVe1/b23Z3B2NCwZXljmskPCbOVgQoZvztDvVXQ3aTwZFe3dS
 cwyms6X8o3Gibpk7PWUFxlkqmML2+KQKm2BWPJ4XmhMJAXy0ZoJJush6WJhq9aJY3jF7
 B53MiNqM99NeWrdsKkLp0J6IAPrOpDa2QrbCcIZiwikHgJ6bldJtgl6P5odg+DMTwfSe
 0rBtGvC29VNHFN+Hn7MzNyJ36U9I2s0y4qRtgm5janBrHtUxgyFjdHE4eEy2+O4puS+Y
 IhPw==
X-Gm-Message-State: AB4q+uHZ0JrcpkIsBn/94JSTAZRGWEh9Fh06v2vGOJlPdWSOeofpxkyD
 QwDoK3XEMQe25L7Dg3yI07eYDSJYr5Tv+a0OZzrYFzisqNvIGi5a1OF+X/xzRZXCUlpgsmvhTbQ
 rzoR/9S0xORnyoIwvrYU10v0jEOt92hHtyOSYPOavOFnPQFaX9QQMvgeOy5Xu+3jQ9rdNMUon56
 TTsRKToA==
X-Gm-Gg: AZFdTZd4VOGUbEJJ6IkEjHPlVx1TxeVWvVu5wBSiKWeiXp9Uagy2L+MJ5oqeXFpR5Zm
 wMfZHO/uVFtgquP/0g1fbXG8nPJDcAb3R48u5pZrz+7+V+ldbk6mk5/s7+qpH20D4oah0745S6l
 g/Nur/c0EZrs00mhgI3CuvOPiesFOrjeQJJHlABGdQgOT+OReStj2t33s3qZwL3YIyCqhhnRuju
 76sGoDWXD2RfhT/HgvuBF7OsbZ7+GC9SHmcVdRi7DlpFR32lGyGOeiBngFgHTUPBs8DmBVv0wZO
 WcQCCG79eZz6+Vc1FnmQcswidUebi/XdwDI5wvn/syuOblaczB02Rp8KXqBReLy+qa5gEXz4LHF
 Ig+2wJ55bS7Y58ivh2oRGwZqTCgUGm0LDGbGLEf67sTBDnGak8nT0B5EUBjqE2pP/dIZuF6qCfz
 4GqGxCEcsmu5joHrL9kPdWlZ0L4KiazRpvWcIoU/wZBByhdhImNirv11gOjnRr1n5Qb8mTjzxcf
 3+P7cOoGISULh5A46sJf4aoGKBn2Jk/oyP9mbtBBENjiDV0/cOdFZPFUGe2xV00Z0z7g95N2KdW
 jAWR1bT2omfrhs8zD4OFQPRpGlJ2fu5YTvzmFxbKeb3zkQb3BOnutuqF41Hy04qAV8AaoWQwrIF
 mCMKA79Bh+1qcwRe0X+TkdVmwBDTkMWWRgYGk7Cx8jsIPxFFr78oI1Iz3gBxId91HN3Vy+4zjHP
 Mx6HK/4QuXFxgRqoPhM18S5VS0djX3aMARZpoKnQ==
X-Received: by 2002:a05:600d:6504:20b0:4bd:84dc:6b3c with SMTP id
 5b1f17b1804b1-4bd92d42d53mr55402225e9.27.1797454243168; 
 Wed, 16 Dec 2026 12:50:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaeaasm129313915e9.10.2026.12.16.12.50.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:50:42 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 20:50:42 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
X-Gerrit-Change-Number: 2444
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2444?usp=email>
X-Gerrit-Commit: 190590042ddeec9daa4058e8a2fb20ac23a6c2f3
References: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDU0MjQxMDAwLklhY2M2MDk2YjU3NjVlY2JiZDIyMTZmNDYzOWFkNjM2Yjk5MjMxOThkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <75f710b9236c0a4b753cda3e37eb3c46157b276e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdvxZ-000000002Tm-45KP
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dns: Avoid sign
 conversion warning in dns_server_addr_parse
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3845452453296897772=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3845452453296897772==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1xTgHe0xi80="; charset=UTF-8

--1xTgHe0xi80=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2444?usp=3Demail

to review the following change=2E
=


Change subject: dns: Avoid sign conversion warning in dns_server_addr_par=
se
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dns: Avoid=
 sign conversion warning in dns_server_addr_parse

We need to cast this at =
some point before memcpy=2E

Use last_colon instead of first_colon since th=
e rest
of the code above it does=2E We can only reach this code
if they are=
 identical so it doesn't change the behavior=2E

Change-Id: Iacc6096b5765ec=
bbd2216f4639ad636b9923198d
Signed-off-by: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
---
M src/openvpn/dns=2Ec
1 file changed, 2 insertions(+), 11 de=
letions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/44/2444/1

diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
ind=
ex 8c6fd97=2E=2E1467aae 100644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/=
dns=2Ec
@@ -58,11 +58,6 @@
     return true;
 }
 
-#if defined(__GNUC__) ||=
 defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ig=
nored "-Wsign-conversion"
-#endif
-
 bool
 dns_server_addr_parse(struct dns=
_server *server, const char *addr)
 {
@@ -88,7 +83,7 @@
             {
    =
             return false;
             }
-            copylen =3D first_co=
lon - addr;
+            copylen =3D (size_t)(last_colon - addr);
         =
}
         af =3D AF_INET;
     }
@@ -103,7 +98,7 @@
             {
       =
          return false;
             }
-            copylen =3D bracket - a=
ddr;
+            copylen =3D (size_t)(bracket - addr);
         }
        =
 af =3D AF_INET6;
     }
@@ -149,10 +144,6 @@
     return true;
 }
 
-#if d=
efined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
=
-
 bool
 dns_domain_list_append(struct dns_domain **entry, char **domains, =
struct gc_arena *gc)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2444?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
Gerrit-Change-Number: 2444=

Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Eco=
m>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>

--1xTgHe0xi80=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">dns: Avoid sign conversion warning in dns_server_addr_pars=
e<br><br>We need to cast this at some point before memcpy=2E<br><br>Use las=
t_colon instead of first_colon since the rest<br>of the code above it does=
=2E We can only reach this code<br>if they are identical so it doesn&#39;t =
change the behavior=2E<br><br>Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9=
923198d<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
<br>---<br>M src/openvpn/dns=2Ec<br>1 file changed, 2 insertions(+), 11 del=
etions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/44/2444/1</pre><pre style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/dns=
=2Ec b/src/openvpn/dns=2Ec</span><br><span>index 8c6fd97=2E=2E1467aae 10064=
4</span><br><span>--- a/src/openvpn/dns=2Ec</span><br><span>+++ b/src/openv=
pn/dns=2Ec</span><br><span>@@ -58,11 +58,6 @@</span><br><span>     return t=
rue;</span><br><span> }</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic igno=
red &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span> bool</span><br><span> dns_server_addr_parse(struct dns_serve=
r *server, const char *addr)</span><br><span> {</span><br><span>@@ -88,7 +8=
3,7 @@</span><br><span>             {</span><br><span>                 retu=
rn false;</span><br><span>             }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            copylen =3D first_colon - addr;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            copylen =3D (size_t)=
(last_colon - addr);</span><br><span>         }</span><br><span>         af=
 =3D AF_INET;</span><br><span>     }</span><br><span>@@ -103,7 +98,7 @@</sp=
an><br><span>             {</span><br><span>                 return false;<=
/span><br><span>             }</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            copylen =3D bracket - addr;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            copylen =3D (size_t)(bracket - add=
r);</span><br><span>         }</span><br><span>         af =3D AF_INET6;</s=
pan><br><span>     }</span><br><span>@@ -149,10 +144,6 @@</span><br><span> =
    return true;</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnosti=
c pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool</span><b=
r><span> dns_domain_list_append(struct dns_domain **entry, char **domains, =
struct gc_arena *gc)</span><br><span> {</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail">chan=
ge 2444</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div styl=
e=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:no=
ne"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Number: 2444 </div>
<div style=3D"display:none"> Ger=
rit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--1xTgHe0xi80=--


--===============3845452453296897772==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3845452453296897772==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3845452453296897772==--

