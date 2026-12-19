Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CD2606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 20:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DQhvQtR/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TTpIrQqb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tvpq8M4Q;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEDlhPvt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:From:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=cATrrGzi1KLBLXLojHg0SEBo/x9xrOMTJddR7LB01GA=; b=DQhvQtR/p+9/yPZJxK6A/c7rvq
	BKa1USLMrYLO4bFfJ3m/d9nxiJ/jiEpLqgcUPvGFS5Qz7/rlUU6IiZ8dCDwv6+0rHZl2ZX+yFFaaM
	M24l7MBE0sR8ASQipSf08P+KfAjKx7e5BPQy1x9vJG+st1rfZI/yNk05iSf765uYgvEk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf0ni-000000003A4-3Mgo;
	Sat, 19 Dec 2026 20:13:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xf0nh-0000000039x-22lz
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 20:13:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tGuqslVCmTWUi7uA9ChbxEqNHBErgJU6sb0r9a+mNYs=; b=TTpIrQqbXKZMssotQDEEZgd/cb
 mjWAaPPKd/OTydRjkuVUz4RCUBTkvprPFTseXNer2oDLgxPXTurn2lpsDKABHeUGzdKEW0oq+93KU
 cNERl/wYXdXJT8du8p07Dv00PfQ8FMkO2Pe52nxZZKZd2rvxWAcvTKjAOkX98EGDdFnU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tGuqslVCmTWUi7uA9ChbxEqNHBErgJU6sb0r9a+mNYs=; b=Tvpq8M4QOwxAgqv1FEpatH9Yrl
 qGbzKSPLHY0i8TfnpXqfDr5kpPQ2/RYJKYLAnZhB0C3oCQLH9PxVRLBantq0eg4treXoCmFa1LAv6
 UNme8Ju4QIuELxAWU5TCNWYCQwX7mABttG+s7/pTjxNhzntHMwzIyQnOvMtDoJtmztfw=;
Received: from mail-ed1-f50.google.com ([209.85.208.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf0ng-000000006Q0-3sLh for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 20:13:05 +0000
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b587538a37so3613181a12.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 12:13:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797711178; cv=none;
 d=google.com; s=arc-20260327;
 b=IeHMq4sz4dbWjmjnf1DbT7JuYkBGEl31+yMnpOSsE5uIHWu9e7Tcr13tcJWlGlHhQ5
 QfyVFvf02Ghw9IQT0wNmRMTOwuJU74z0Q8nQN7a8XT004CoRauju1DZHjxnigWRUWJrM
 pT6IodSy3SCtzbc9+esH447IiJBcESYkdhYo5RhRcVr5EnywbAiuouJQ4kmuiUpJ33yp
 S3OAtA7T58jbuC3R3Qa9p7EKO5yDddHuJ+WxxrukPjan/qjYlhp/rSHkvMNNGnI02e6P
 rg5b+nmxW4Ikpa86iSOgWsHNL6NQFfQDhiJPwNzy47eTwD5ugjSHqYaunBjZJKoZq+gT
 J/cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=tGuqslVCmTWUi7uA9ChbxEqNHBErgJU6sb0r9a+mNYs=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=F+3h8wiHPI8+bwA7gyJnSjsq+K0PH0Joau9225Xanrsbr9TdYJfcZbwBEWiuhDno4B
 8d8PKICc4DhyWcKDPGHk0SjILksZzV6+FKEFTM8gNL5YvPxiFwrb8YU62blo+uKMk9RE
 ZK69aeLNy8QGQUNtjxAp/mqV4Vs0HNaXuuripCEm+3Fm5MMGBry9n/pVa2WtZcLDWfyK
 37tZ0KXarUQNGAaJOopJfWMj+EuO63ToiccbJSsogcXXp1Iuq30/qufSG2ttDqomuHB/
 OZkit0u6eEKIcfwevZlyI/fUku4NbPXHnNVqV108lTyas092h+Ac2NN64XyW3m7u6rvd
 OIWg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797711178; x=1798315978; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tGuqslVCmTWUi7uA9ChbxEqNHBErgJU6sb0r9a+mNYs=;
 b=gEDlhPvtZADVec7D05sUU5JC/JC8fg/T/+1oU+wT4nmJs27wGgrxofROWn19aVveYv
 YXo7aGRlBKyNsMpSN3nUWqB/C5hmjb+DPB++Y0ZnwOkbD/FQ8eVPv8bqiY8xudQRNNso
 ZPYdBT5fdqikRiEJt300Iy9o2mGNk9htuX/xVwB9Uys5pbOwZG3Ikgnb/SLV59vSU0OM
 tPH9ZA8sypumohLQBXma96V2/+LiHlHS243+5F+g7vzOoBmPkx4isE+bnNuwX025jhAX
 ianXKKnIC1SB/eUACLhgDWfW2fL7hX09wolCZkiyZwEAGLmchZg9xnNgDzTM02/Vyp9W
 ZKyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797711178; x=1798315978;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tGuqslVCmTWUi7uA9ChbxEqNHBErgJU6sb0r9a+mNYs=;
 b=YAu4o+2XV6xZ3rJqT17q/fOdsK20DLplvMInAn+JQu5Fa2/kMr70ZcW5ZTXcnXzz+B
 WLFdz+w+ZBNLJfcIczI3vfZur2xfrU7Cz8GVSFT2U3XGDxbRZb4xv9DRtKdin9tsgkPT
 BgwGpB1GybcxoZvBa/7Adg+qprdgLKXAxlUSIzEjhI3H1BT7owxp4BwbZLlpQSG4NdCU
 2GBu/QrEgPuEW4Ftm72m40Yt2gMJKQcGG4Fr6MImBIBuNiaj27e8HXmdoUKkHizr3qTd
 dJM9o+L1Ouz9j0Yes9vlAKYtbKToKWAdXbXgfrkW6S1QgM5iD8g0VOJqmURPAGyZTzDq
 /ZLg==
X-Gm-Message-State: AB4q+uGp5ineIe6GBdv43TL4bv5jwQSdp6DcUj5gnMUf4VHu/1kucnQk
 sVFG7QEsEuM49YAwChEYFdu71sY9SZk+x+vFXRX2YSZuorjInV8CCQBrPYOCYZUXXlTTzaFMtWk
 Okq0I90v1qpNyGjlPfAHN5/VmUP9DZ7L6Cw==
X-Gm-Gg: AZFdTZfnfF3Q/GpdYA02XuXDTirXwvdeuzZw0JuzqTyjqlcEy8Gd5PWW86KeRPAl1wy
 B6lAcbZ5BldjQ6D4GhYfWewGHM+vdwr76nhUCAo2kEcr2vCqQWNUsJC0CYzea3Fn09r4YEmiPxU
 lW+KfFGMI7YkyWbKBBi7Qm/0g67BfPUGrfayr7r6Jo1etUENQXXH7IeTiXVUjROtwp7BF4Tgbk+
 p9EzK7vaYUi/BuTmOhhX5a20cw6jCd9ZSLDbZn6uGxBPYSEgkJGzDdU11XK6iohU/XUcUNeyGrm
 2IJ0PABoiopZFnvHv3DNpn05CVr/IokSUWhZOFlTeKSFHDWKbA/5AMF6tY77ZwXiY84r87kn3+y
 wEhVkQ7P+vLxW6pNr0877kcK2QpHFy2fYgu7lgff/1jKAggwtRcs46MWThdM=
X-Received: by 2002:a05:6402:3254:20b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6ce6505a007mr886455a12.28.1797711178167; Sat, 19 Dec 2026
 12:12:58 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 12:12:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Robson Pereira <robsonapwork@gmail.com>
Date: Sat, 19 Dec 2026 12:12:55 -0800
X-Gm-Features: Aa3M54q7VNUuJrBtBfxilyujqh5tFpNWbJjZhj4kicPIP76G1FOvth82HLGvLUw
Message-ID: <CAKcchas-5iULqOVx0OUBSnBuU65G_vFV_oj7_DUC+4G15b_hhw@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="0000000000002f33f906630240c0"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf0ng-000000006Q0-3sLh
Subject: [Openvpn-devel] [PATCH] dco: let --client-nat and --block-ipv6
 disable data channel offload
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000002f33f906630240c0
Content-Type: multipart/alternative; boundary="0000000000002f33f806630240be"

--0000000000002f33f806630240be
Content-Type: text/plain; charset="UTF-8"

Hi,

This is for GitHub #1165: --client-nat only works in userspace, so
with DCO it silently does nothing. The patch adds it to
dco_check_option(), next to --fragment and compression, so OpenVPN
falls back to the userspace data path and prints a note saying why.

I added --block-ipv6 as well, since it is in the same situation (the
ICMPv6 answer is built in process_ip_header()), and there it means
IPv6 goes into the tunnel even though the config asks to block it.
Happy to drop that half if you'd rather keep this to client-nat.
(It doesn't touch the server-side direction problem from #1191, which
PR #1197 is working on.)

I don't have a kernel with ovpn here, so I tested with a DCO-enabled
build and gdb forcing dco_available() to return true: before the
patch OpenVPN kept DCO on with either option, now it turns it off and
prints the note. Without the options nothing changes. make check
passes, apart from t_net, which needs a dummy interface my test box
doesn't have.

One thing I left alone: a server can also push both options, and a
DCO client still ignores them then. Rejecting them in
dco_check_pull_options() would stop clients that connect fine today,
so that seemed like your call. I can add it if you want.

Patch attached (git format-patch). Frank, if Gerrit is easier, feel
free to push it there like last time. It was written with help from
Claude, as the Assisted-by line says.

Robson

--0000000000002f33f806630240be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>This is for GitHub #1165: --client=
-nat only works in userspace, so<br>with DCO it silently does nothing. The =
patch adds it to<br>dco_check_option(), next to --fragment and compression,=
 so OpenVPN<br>falls back to the userspace data path and prints a note sayi=
ng why.<br><br>I added --block-ipv6 as well, since it is in the same situat=
ion (the<br>ICMPv6 answer is built in process_ip_header()), and there it me=
ans<br>IPv6 goes into the tunnel even though the config asks to block it.<b=
r>Happy to drop that half if you&#39;d rather keep this to client-nat.<br>(=
It doesn&#39;t touch the server-side direction problem from #1191, which<br=
>PR #1197 is working on.)<br><br>I don&#39;t have a kernel with ovpn here, =
so I tested with a DCO-enabled<br>build and gdb forcing dco_available() to =
return true: before the<br>patch OpenVPN kept DCO on with either option, no=
w it turns it off and<br>prints the note. Without the options nothing chang=
es. make check<br>passes, apart from t_net, which needs a dummy interface m=
y test box<br>doesn&#39;t have.<br><br>One thing I left alone: a server can=
 also push both options, and a<br>DCO client still ignores them then. Rejec=
ting them in<br>dco_check_pull_options() would stop clients that connect fi=
ne today,<br>so that seemed like your call. I can add it if you want.<br><b=
r>Patch attached (git format-patch). Frank, if Gerrit is easier, feel<br>fr=
ee to push it there like last time. It was written with help from<br>Claude=
, as the Assisted-by line says.<br><br>Robson<br></div></body></html>

--0000000000002f33f806630240be--
--0000000000002f33f906630240c0
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-dco-let-client-nat-and-block-ipv6-disable-data-chann.patch"
Content-Disposition: attachment; 
	filename="0001-dco-let-client-nat-and-block-ipv6-disable-data-chann.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: ab37002bee42da2c_0.1

RnJvbSA0N2FjZmQyMzk1Y2RlODkzNjBiM2NmNzg3ZDQ2ODFkM2FmYjQxZTc1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAxOSBEZWMgMjAyNiAyMDowODoxMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hd
IGRjbzogbGV0IC0tY2xpZW50LW5hdCBhbmQgLS1ibG9jay1pcHY2IGRpc2FibGUgZGF0YSBjaGFu
bmVsCiBvZmZsb2FkCgpCb3RoIG9wdGlvbnMgd29yayBvbiB0aGUgZGF0YSBwYWNrZXRzIGluIHVz
ZXJzcGFjZTogLS1jbGllbnQtbmF0CnJld3JpdGVzIGFkZHJlc3NlcyBpbiBwcm9jZXNzX2lwX2hl
YWRlcigpLCBhbmQgLS1ibG9jay1pcHY2IGFuc3dlcnMKSVB2NiBwYWNrZXRzIHdpdGggYW4gSUNN
UHY2IGVycm9yIHRoZXJlLiBXaXRoIG92cG4tZGNvIHRoZSBkYXRhCnBhY2tldHMgbmV2ZXIgcmVh
Y2ggdXNlcnNwYWNlLCBzbyBib3RoIG9wdGlvbnMgYXJlIHNpbGVudGx5IGlnbm9yZWQuCkZvciAt
LWJsb2NrLWlwdjYgdGhhdCBtZWFucyBJUHY2IGdvZXMgaW50byB0aGUgdHVubmVsIGV2ZW4gdGhv
dWdoIHRoZQpjb25maWcgYXNrcyBmb3IgaXQgdG8gYmUgYmxvY2tlZC4KCkFkZCB0aGVtIHRvIGRj
b19jaGVja19vcHRpb24oKSwgbGlrZSAtLWZyYWdtZW50IGFuZCBjb21wcmVzc2lvbiwgc28KT3Bl
blZQTiBmYWxscyBiYWNrIHRvIHRoZSB1c2Vyc3BhY2UgZGF0YSBwYXRoIGFuZCBzYXlzIHdoeS4K
ClRlc3RlZCBvbiBhIGNsaWVudCB3aXRoIGEgRENPLWVuYWJsZWQgYnVpbGQsIHdpdGggZ2RiIG1h
a2luZwpkY29fYXZhaWxhYmxlKCkgcmV0dXJuIHRydWUgdG8gc3RhbmQgaW4gZm9yIGEga2VybmVs
IHdpdGggb3ZwbjoKYmVmb3JlLCBPcGVuVlBOIGtlcHQgRENPIG9uIHdpdGggZWl0aGVyIG9wdGlv
bjsgbm93IGl0IHByaW50cwoiTm90ZTogLS1jbGllbnQtbmF0IGRpc2FibGVzIGRhdGEgY2hhbm5l
bCBvZmZsb2FkLiIgKG9yIHRoZQotLWJsb2NrLWlwdjYgb25lKSBhbmQgdHVybnMgRENPIG9mZi4g
V2l0aG91dCBlaXRoZXIgb3B0aW9uIERDTyBzdGF5cwpvbiBhcyBiZWZvcmUuCgpHaXRIdWI6IGNs
b3NlcyBPcGVuVlBOL29wZW52cG4jMTE2NQpBc3Npc3RlZC1ieTogQ2xhdWRlIENvZGU6Y2xhdWRl
LW9wdXMtNS01ClNpZ25lZC1vZmYtYnk6IFJvYnNvbiBQZXJlaXJhIDxyb2Jzb25hcHdvcmtAZ21h
aWwuY29tPgotLS0KIHNyYy9vcGVudnBuL2Rjby5jIHwgMTQgKysrKysrKysrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vZGNv
LmMgYi9zcmMvb3BlbnZwbi9kY28uYwppbmRleCAzYzg1YzExZC4uYTU1ZjBkMWEgMTAwNjQ0Ci0t
LSBhL3NyYy9vcGVudnBuL2Rjby5jCisrKyBiL3NyYy9vcGVudnBuL2Rjby5jCkBAIC00ODIsNiAr
NDgyLDIwIEBAIGRjb19jaGVja19vcHRpb24obXNnbHZsX3QgbXNnbGV2ZWwsIGNvbnN0IHN0cnVj
dCBvcHRpb25zICpvKQogICAgIH0KICNlbmRpZgogCisgICAgLyogdGhlc2UgcmV3cml0ZSBvciBh
bnN3ZXIgcGFja2V0cyBpbiB1c2Vyc3BhY2UsIHdoaWNoIG5ldmVyIHNlZXMgdGhlCisgICAgICog
ZGF0YSBwYWNrZXRzIHdoZW4gb3Zwbi1kY28gaXMgaW4gdXNlICovCisgICAgaWYgKG8tPmNsaWVu
dF9uYXQpCisgICAgeworICAgICAgICBtc2cobXNnbGV2ZWwsICJOb3RlOiAtLWNsaWVudC1uYXQg
ZGlzYWJsZXMgZGF0YSBjaGFubmVsIG9mZmxvYWQuIik7CisgICAgICAgIHJldHVybiBmYWxzZTsK
KyAgICB9CisKKyAgICBpZiAoby0+YmxvY2tfaXB2NikKKyAgICB7CisgICAgICAgIG1zZyhtc2ds
ZXZlbCwgIk5vdGU6IC0tYmxvY2staXB2NiBkaXNhYmxlcyBkYXRhIGNoYW5uZWwgb2ZmbG9hZC4i
KTsKKyAgICAgICAgcmV0dXJuIGZhbHNlOworICAgIH0KKwogICAgIHN0cnVjdCBnY19hcmVuYSBn
YyA9IGdjX25ldygpOwogICAgIGNoYXIgKnRtcF9jaXBoZXJzID0gc3RyaW5nX2FsbG9jKG8tPm5j
cF9jaXBoZXJzLCAmZ2MpOwogICAgIGNvbnN0IGNoYXIgKnRva2VuOwotLSAKMi40My4wCgo=
--0000000000002f33f906630240c0
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--0000000000002f33f906630240c0
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--0000000000002f33f906630240c0--

