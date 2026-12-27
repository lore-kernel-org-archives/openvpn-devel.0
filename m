Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02301606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 12:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=APfNrW/+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=geHiSUtN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KekuEYyb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=duXM8DKp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=koKF8W2xCQvxOXvjZXTp99JXF3d289U/t6jpDJ/vpAE=; b=APfNrW/+2QKDKSZgbWIJmW5+iq
	BVJPrjPq4QplvYIivX2pkNPQBUUDVJfLodwoqep4HT16gGEB+j/aUSOwqAhr5yAMDNihbDt0d2T8c
	3e5fZL6IdrqHLbR2oWQt9VGwhLho9C83iB7SJ6QxDqCeI+RpSGUKJFu6nWyfY81aXh3A=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhn72-000000002L3-19HY;
	Sun, 27 Dec 2026 12:12:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhn71-000000002Kv-1hgz
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 12:12:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6eQ5DCQbexzu0s/0zE+IYORbOUu4qlBY2kgmDbpE/Oc=; b=geHiSUtNvQjz2lU150kxnETVSa
 0f4JOVSf54Xt4FVPQ047HMeE7EQLfKvPrc5lfBLXR0Nun+8q9g4uZS/llRGczlQF7Cd8XOY5RbL91
 mpmFK7Kz4QBPWb2PF9GfXA5zx97KVY8WLVV/lSUfIhxDmfUB6kacsJJQ4SkckkZt6rio=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6eQ5DCQbexzu0s/0zE+IYORbOUu4qlBY2kgmDbpE/Oc=; b=KekuEYybuthTxKsmg+ehHdDR40
 ZzDa/FGOYaBlI20PGd4IaCREC8uVGjIFZFiZGyaHhbSylN6UP/wT/zplVHLQXSoJi3hqi0KsgZqZq
 E9eWRNVXxAp2ECYeqp6MWzCqqhKXWAu9zju0S+0TgeANScFVcjFykOY4ir5sy2HoIk6o=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhn6z-000000003D5-3A34 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 12:12:31 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso1984504f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 04:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798373543; x=1798978343; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6eQ5DCQbexzu0s/0zE+IYORbOUu4qlBY2kgmDbpE/Oc=;
 b=duXM8DKp30EiSHY3JfSEhGpBeJgk9dONQQ04DnajOZgpmET2sHjEzu4iRKYXY7vfaF
 236Ipi7+LTNiX0wRoK3gCNaIk7UiF5i8qHjbXEXfkAT1IoJiADeWT2Hkq2rdTGCpvO+A
 3EOcW8F7m/aOLlPxPzuzI4JNISUCBGBdD+zUjPxh+mNDGGvoGaruQk8y+AYijEeKfYxB
 lK8HJSqT97yD+4oQ2k/c5lnlWurOWz7jKfxIyku9JGob/xDtHOQdwqOeUkZo8v1cBnGS
 HWptbG7D1f6uZqWCwDDS6dHVynk/7o2XWuMFkPRlbKNaEaVZDK4NyXyheax0NmEKEXPy
 XsrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798373543; x=1798978343;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6eQ5DCQbexzu0s/0zE+IYORbOUu4qlBY2kgmDbpE/Oc=;
 b=icOR6chMC1eSUu7mE4e8bj3tubXN1tK9+T+40EKsMyk4Ydem7Sm5DPNqKrPPHUIS2/
 ZIb0lczM+/zLCVA79Ke0hDU+V2FG25NmkrerNUBPY607ZmiXz1GkzmC1eZ4oK27mhKGJ
 VF02NutN6SqRfqUWEhsit/gVaO5L/V1K0zXnCZfOKFeJ8K9Cn5eF0T5J2amwDp35Xa+a
 almQcHvbcfe3NpGnz7JQ6Ghh7gWDldnroomRFl9+jrWi+RCvjO2J9hGvPe0HR9cEocVi
 AVJvbxGTzP2O/rbSbWo8wLpgE/FxLg+sstc/EUKJ1iGhWm3cstWLII6fZvtIBszgVhU4
 3JsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHyoHpZHULpu7G6oLnY2MzHkt255KZt2gEbC9CJTuO0DyqFYqNaMHYdIIJ0lMqy5dEocEw80dYCE+pbvPLF@lists.sourceforge.net
X-Gm-Message-State: AB4q+uETg+yuuebkaD1DnWzcd6kGffzUsNIbUJWBz6ySkUOS1JRGfSkt
 B5gR7hJTAvl4XeBJhmL68CXudpXUmIvivFja85f9LnjF7V7EhJNGFpeaJavY+Y5+eSSn0pXjQk0
 5PH81FpbE0JAJdSs5pPcKBJ/AwblXLkamc5tszZXL4SexoaVuKFFfiLEzH8ai+K3eKT88xEUWA0
 tD44CG5Q==
X-Gm-Gg: AZFdTZdS6kRB51luQ3mp0z/8LXEcoIqXMmG95yTkBE/X4ekrymCBLCwktsz1vVHXcw2
 ZEmvq7GVcz4u2i3JWOaGcIrmZq4yPfyj8AuyDqWI8nS/IAjxgM8k3nqCJvoDnyRfULvcNTiuBRn
 pdmvZc0nhmrCBPxSsnhVaTTIlminF3sq3rReHsKK+KwPpSTrTw8I8OnmYe2UN9/3Od2UXz349BN
 JzxLlwc3NPrQ+FfuiJRLsjx47CrYAb070GyMHnZpp/mbpM5o3ubsKQMGjEB1j1yoRV0O0GeW0zA
 PIj9flh/4ODTnYXtnFFAqD9OB5p67HugUL+x0T24btRGM2HoCNxt6kLOspYFJK8CcgdgCkinBdR
 jebJiKe7e96IthukGR2eAty2rNgKi/EMy7Oki/HgPie5WPHLSZEmgKQ+bZAjZScLFo+tksbvY05
 pks+TvC7nvVPA/mQYZOBwvihT2Xtlj8bQlLk3sc46pau9uFOi9bRtdPqynAz0QbUjCQpymwWxKq
 +XH00NIVWgvuxe0ziI6q/4OBecXehbAp156cTBFsse1IY5wLbf/gfsnItCotJGbBQMr74lvfXd6
 DgVBbANdsnDfVKGvdPc1mh/raRI/rXGpmqMwndS2CB6VRVQ9DvUKVonvlzLSgNuMpo8SjKZaP7j
 vnXscIvUK+UojKptuRVFeq+ULjHSs5L/yt00wa1ZGvpFh95pmj6DNpTjZJwT2k+YI3Ff+qYAN86
 i89xIcM3VUYjRf/mtxXIGumQcPW1bqvOiqyEbCVsU=
X-Received: by 2002:a05:6000:2385:b0:4eb:65e7:b4c6 with SMTP id
 ffacd0b85a97d-4effe7bd4cfmr28010514f8f.25.1798373542572; 
 Sun, 27 Dec 2026 04:12:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm27874881f8f.11.2026.12.27.04.12.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:12:22 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 12:12:21 +0000
To: Marek Zarychta <zarychtam@plan-b.pwste.edu.pl>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 12:12:21 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5579936d0f652f686aafd83591bf5caace7e2935-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhn6z-000000003D5-3A34
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 zarychtam@plan-b.pwste.edu.pl, openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7382560407818316542=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7382560407818316542==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HwRehZwkJsg="; charset=UTF-8

--HwRehZwkJsg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marek Zarychta=2E

Gert=
 Doering has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 4:

(2 comments)

Patchset:

PS4: 
I would reword the=
 manpage and help text slightly=2E


File doc/man-sections/vpn-network-opti=
ons=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/d29e329=
4_6ffec4fb?usp=3Demail :
PS4, Line 311:   FIB (0), regardless of the FIB Op=
enVPN runs in=2E
with the new NET_ROUTE_TABLE_DEFAULT handling, I would rew=
ord this slightly - it's technically correct (as `ifconfig` does not inheri=
t the setfib setting, so the interface lands in Fib 0) but this sounds as i=
f this is what OpenVPN is actively doing=2E

So maybe "If not set, OpenVPN =
will leave the fib selection to ifconfig, which currently is always 'fib 0'=
"?

(Same for the online help)



-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-Numbe=
r: 2474
Gerrit-PatchSet: 4
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=
=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewe=
r: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Marek Zarychta <zarychta=
m@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Comment-Date: Sun, 27 Dec 2026 12:12:21=
 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--HwRehZwkJsg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marek Zarychta=2E </p>
<p>Gert Doering =
has posted comments on this change by Marek Zarychta=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a><=
/p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474=
?tab=3Dcomments&amp;usp=3Demail">Patch Set #4:</a> </p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">I would reword the =
manpage and help text slightly=2E</p></li></ul></li><li style=3D"margin: 0;=
 padding: 0;"><p>File doc/man-sections/vpn-network-options=2Erst:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2474/comment/d29e3294_6ffec4fb?usp=3Demail">Patch Set =
#4, Line 311:</a> <code style=3D"font-family:monospace,monospace">  FIB (0)=
, regardless of the FIB OpenVPN runs in=2E</code></p><p class=3D"blocks" st=
yle=3D"white-space: pre-wrap; word-wrap: break-word;">with the new NET_ROUT=
E_TABLE_DEFAULT handling, I would reword this slightly - it&#39;s technical=
ly correct (as `ifconfig` does not inherit the setfib setting, so the inter=
face lands in Fib 0) but this sounds as if this is what OpenVPN is actively=
 doing=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">So maybe &quot;If not set, OpenVPN will leave the fib selecti=
on to ifconfig, which currently is always &#39;fib 0&#39;&quot;?</p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">(Same =
for the online help)</p></li></ul></li></ul><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d8c=
43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;za=
rychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek Zary=
chta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 12:=
12:21 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></htm=
l>
--HwRehZwkJsg=--


--===============7382560407818316542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7382560407818316542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7382560407818316542==--

