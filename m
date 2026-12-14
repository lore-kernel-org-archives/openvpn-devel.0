Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B0E606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=g68uujvN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QdSnGejX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LRUpBmvL;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdjl7WLw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:From:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=490HCvoH65PwEwvUBXHmkjYIuD/UlQh0ucA6FaiqwwU=; b=g68uujvN83yjp6xhROqInpUm8w
	Vm31G0Rnv2ZLfWwK8CL+E6fMIVZGJ+ppLGuJ8Vs40ktH/rHUdnXJ8dzIlFCXvX5BoReVkI8srnl3Z
	pFGzE5pXYimBcekndQY2vAm7n1FmTsKPScYu8WTpgcULyrYVXOdZzL6XBIwtCvw7N6YY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8m6-000000007IY-1nnO;
	Mon, 14 Dec 2026 16:19:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xd8m4-000000007IR-2Mwi
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:19:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PuEGAQAqT0sN0MoeTfBov5+jGyZmMS0CWHIa+Z5E1lo=; b=QdSnGejXLo984iu1hOajCBiS08
 /OjIMLOV+1xWWwVhvhQWoowNvBeWs6lqVyyveyuK2YdppgvEEo/1XYaBl0EDZDrTUFUB5Kdku4CtT
 4+OAgsGsRJHQvRMNgGUsyhH0/u+s5PwTt3dzc9zVOVBlnkM9qpwkOaJzxpJe44x5PCNg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PuEGAQAqT0sN0MoeTfBov5+jGyZmMS0CWHIa+Z5E1lo=; b=LRUpBmvLhgg7Z1I8mJ1hPKdC3K
 sZjvyxoU6bJepqrxbHuzY6LS7xvzjwnZQxQQu7eSckwAI95ih/HyfItgEwZYZN4RAPq9EV65gmCsF
 4lkv5CuPi3lf4yq/uZ8D07FMjWS8M3ogGhr6CSkRUDzwtw26/dutosB393+3XET28pXk=;
Received: from mail-ej1-f50.google.com ([209.85.218.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8m2-000000002Bo-3sR1 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:19:40 +0000
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c55e81a4f7aso433456266b.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:19:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265172; cv=none;
 d=google.com; s=arc-20260327;
 b=iK6wZ9Zjcb1Bs8OkJvlzCYNuX1qRGgRTA9HQQmPMMOJvkigNjKWEj9E9royfyiYwRW
 GBdpTSjxnaXIHi/c6KChl1z+yevj/lAPzYzPPGS0CSW+8t+pu9XXLVoWYDZojUYPM8xy
 DI5GF5KQEsUKr1mmRhsfYa/9PMXj8zh3fd8VFOYpiVIzCHkkGZvf8DNfTaWE75TgjVBb
 m4ZoG+8ZvV3Yub5hDXy/WJuC1yVbreLTIJUmPKZORzAbsYMw6zr12h81mn3bx27WMCeV
 b/wT517UWP2EOuk7bhJkvZJecu6QFZMir8bzentYwQueALlj6m6qa6vHoHcKXVEMh3XL
 NrdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=PuEGAQAqT0sN0MoeTfBov5+jGyZmMS0CWHIa+Z5E1lo=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=agGsOek02QtI6TleJqGXgbSY0P57V5nnHhbIHZU/bX0OAaRhViQjyqeI9Sz1NG+hsg
 nPKGeCnmPVquxyBcv/RxIo4VH4az5UkSueaeyI+Bsaatf57zrZ/mJdkAhjLmMwDe///z
 Y0OM6NkIjjnmY8SySDAU2U9VYifiiSvS21UB3p1Rh5ejbNfFylhuHprEudUW9j+gs8JI
 wWFIdnLfDuQ618zm2UxB/6jigDeAA//hDxIN1raDf5ORSE/ZIFgskbcCDGx6FmtzDexv
 dqGql2sJ8/XH/pz4tX9lTNzwWOEOcl39UlMJ4WZVvk0Srp0wOtjTtF+rCNd3I7wrRs4w
 mz9A==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797265172; x=1797869972; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PuEGAQAqT0sN0MoeTfBov5+jGyZmMS0CWHIa+Z5E1lo=;
 b=mdjl7WLwoKN0jshIhNdSzL9UtyEqHw9DvEF9EwU7PAHhk8sq7boF7TDu53Ndra17lF
 GNjXz0y3GQtsA1f1zt8JScud3QFhjpeKgcFDaN4hbTAv3lmFpLIuIEOnF8f6Z1Rkw4zx
 QljONyYgiYZkXaS7GWBj9hSdve1EJMEqLtzHu1SXo0VjXTF5iKO3ejLp2WuEW0fsrLEu
 3omJrr7WRDWqev5SxHsTB427UTXreid7wKme84UZhsCxOoIB+YHXGhfeyxuO5eOnYDCR
 IU3n/EwgON1n3xp6ljJzHBxtUgOtp9tD+UBlGh/323yJv8Cd+PDofKZeHofu1hbHuBC8
 BDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265172; x=1797869972;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PuEGAQAqT0sN0MoeTfBov5+jGyZmMS0CWHIa+Z5E1lo=;
 b=yaDsoE/ZNiS7nmbVinsI7xJ34mBCgAXViRgamncCI+wkPDAu4zHB+Hfscic/mUuFkn
 tf5e1QAW0NOpKIQBqr/BhaWRSEQXAvB55G0c90wwq7dGObTMG3QB44fO5FnCdOte0Ubu
 LhaZroTM40fDKdrcthNx3jpHkRj7DgTnCWGORoW++e+m60e4cIsBsJBn4XLvNi8ylqAH
 OQJrO5djvVwc4INyoRRvzs3XOl28TRhzO2aRoGHWGlXPYqLwRRFXujhxpnkrXssjsRuS
 oV4osWXwjQZzimJmlTZdR1l445IhbiKwqATUC39bDX/yYJzHarJtoifgDSnI7JGXi8D2
 gWFw==
X-Gm-Message-State: AB4q+uHAxZE/r6/DElTmPBLKWP9lmsMthHGsxhnEZxclXiuIUmdy4Vtf
 3tb3Ij0hx5m8jm2Ty+VOZGsRJPxukn8Eb4R0GKLHsy2Jmg88n/UA/pAxWwLhouJBkukthD6QOuf
 QPNW9YHaR4750ZaNDnOzpJQiYMyk/zr/Rrw==
X-Gm-Gg: AZFdTZdyjU5/GGmseANR6wsThb4QgeDRnUS3z5lKzYJV9nP59wUplcT64ZnUGzfc75H
 X25XaEs2GHywwNb9ycsSbUhxw0Nf8zXoeijNISyDeGkdiWV/dn3AKfWlvCRg9THN6gGgskj/3F/
 GKnnpOP/gRsElgtuREj3FN2ji8eUiEJU6qSQbLizJcVa6ZVvMdyFsM3n+4TvzerdOJLryUu89m/
 5yh0Ig5lzvtCH6FR4+ryTJToNk/khZ9t7F/OR3MO//hxZ748T+IwNXtzet7/lbnlcdw8skSx6Yv
 AcmMuuOWx7WnyerXAZSdu3N6PjIYv6OxxEDV7U7p7+NxM1Rf0Nmpsm1hY2flUy73yMz2NISYzy1
 LLWldGqd4dnEZXx/LGF6Ow7BcsJGjl3b2+M7eYuJLUO6BO5BtCjAJeyN4eH0gDbD7
X-Received: by 2002:a17:907:2da3:b0:c51:3bfa:8d3b with SMTP id
 a640c23a62f3a-c55f39d307dmr444182666b.37.1797265171911; Mon, 14 Dec 2026
 08:19:31 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 10:19:30 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Robson Pereira <robsonapwork@gmail.com>
Date: Mon, 14 Dec 2026 10:19:30 -0600
X-Gm-Features: Aa3M54qtfBLjAe8DtDmlCgZWXpCAatjzcmcth4iE3aHMsfF4BBufvcjLtBbTgYk
Message-ID: <CAKcchau3UkKpj8bqEBuFD_yLbSEky=qZqX_yqx-uGArBXneKNg@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="00000000000023cc4506629a6830"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8m2-000000002Bo-3sR1
Subject: [Openvpn-devel] [PATCH] options: remove every pulled dhcp-option
 from the script env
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

--00000000000023cc4506629a6830
Content-Type: multipart/alternative; boundary="00000000000023cc4406629a682e"

--00000000000023cc4406629a682e
Content-Type: text/plain; charset="UTF-8"

Hi,

This fixes GitHub #1174. When a PUSH_UPDATE replaces or removes
--dhcp-option, delete_all_dhcp_fo() skips every second foreign_option_*
in a row. The --up script that runs after the update then still gets
some of the old values: an old WINS server next to the new one, or
still there after "-dhcp-option". The removed items were also never
freed.

I reproduced it on current master with a server and client on
127.0.0.1, a push-update-broad from the management interface and an
--up script that logs foreign_option_*. With the patch only the new
values are left, for an update and for "-dhcp-option", and an ASan
build reports no leaks. make check passes here, apart from t_net,
which needs a dummy interface my test box doesn't have.

For DNS and DOMAIN the old values also come back on master through the
--dns copy made at the first pull; that's a separate issue, which
Marco's Gerrit 2415 already handles, so this patch doesn't touch it.
It also shares one context line with his 2360 (the
delete_all_dhcp_fo() call in reset_dhcp_options()), so whichever goes
in second needs a trivial rebase.

The patch is attached (git format-patch) so my mail client can't
mangle it. It was written with help from Claude, as the Assisted-by
line says.

Robson

--00000000000023cc4406629a682e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>This fixes GitHub #1174. When a PU=
SH_UPDATE replaces or removes<br>--dhcp-option, delete_all_dhcp_fo() skips =
every second foreign_option_*<br>in a row. The --up script that runs after =
the update then still gets<br>some of the old values: an old WINS server ne=
xt to the new one, or<br>still there after &quot;-dhcp-option&quot;. The re=
moved items were also never<br>freed.<br><br>I reproduced it on current mas=
ter with a server and client on<br>127.0.0.1, a push-update-broad from the =
management interface and an<br>--up script that logs foreign_option_*. With=
 the patch only the new<br>values are left, for an update and for &quot;-dh=
cp-option&quot;, and an ASan<br>build reports no leaks. make check passes h=
ere, apart from t_net,<br>which needs a dummy interface my test box doesn&#=
39;t have.<br><br>For DNS and DOMAIN the old values also come back on maste=
r through the<br>--dns copy made at the first pull; that&#39;s a separate i=
ssue, which<br>Marco&#39;s Gerrit 2415 already handles, so this patch doesn=
&#39;t touch it.<br>It also shares one context line with his 2360 (the<br>d=
elete_all_dhcp_fo() call in reset_dhcp_options()), so whichever goes<br>in =
second needs a trivial rebase.<br><br>The patch is attached (git format-pat=
ch) so my mail client can&#39;t<br>mangle it. It was written with help from=
 Claude, as the Assisted-by<br>line says.<br><br>Robson<br></div></body></h=
tml>

--00000000000023cc4406629a682e--
--00000000000023cc4506629a6830
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-options-remove-every-pulled-dhcp-option-from-the-scr.patch"
Content-Disposition: attachment; 
	filename="0001-options-remove-every-pulled-dhcp-option-from-the-scr.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 110789ddd8f2511_0.1

RnJvbSA1MjlhMDdiOGFmMzZmYTAzMzIxODU0NmM4YTc2YzcyYWZhMGRlMzlhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxNCBEZWMgMjAyNiAxNTozNjowMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hd
IG9wdGlvbnM6IHJlbW92ZSBldmVyeSBwdWxsZWQgZGhjcC1vcHRpb24gZnJvbSB0aGUgc2NyaXB0
IGVudgoKZGVsZXRlX2FsbF9kaGNwX2ZvKCkgbW92ZWQgInByZXYiIHRvIHRoZSBjdXJyZW50IGl0
ZW0gZXZlbiBhZnRlciBpdApoYWQgdW5saW5rZWQgdGhhdCBpdGVtLiBXaGVuIHR3byBmb3JlaWdu
X29wdGlvbl8qIGVudHJpZXMgd2l0aCBhCmRoY3Atb3B0aW9uIHNhdCBuZXh0IHRvIGVhY2ggb3Ro
ZXIgaW4gdGhlIGVudiBsaXN0LCB0aGUgc2Vjb25kIG9uZSB3YXMKInVubGlua2VkIiBmcm9tIHRo
ZSBhbHJlYWR5IHJlbW92ZWQgZmlyc3Qgb25lLCBzbyBpdCBzdGF5ZWQgaW4gdGhlCmxpc3Qgd2hp
bGUgZm9yZWlnbl9vcHRpb25faW5kZXggd2FzIHN0aWxsIGRlY3JlbWVudGVkIGZvciBpdC4KClRo
aXMgcnVucyB3aGVuIGEgUFVTSF9VUERBVEUgcmVwbGFjZXMgb3IgcmVtb3ZlcyAtLWRoY3Atb3B0
aW9uLiBUaGUKLS11cCBzY3JpcHQgdGhhdCBydW5zIGFmdGVyIHRoZSB1cGRhdGUgdGhlbiBzdGls
bCBzZWVzIHNvbWUgb2YgdGhlIG9sZAp2YWx1ZXMsIGFuZCBuZXcgZW50cmllcyByZXVzZSB0aGUg
bG93IG51bWJlcnMsIHNvIG9sZCBhbmQgbmV3IHZhbHVlcwpnZXQgbWl4ZWQuIFdpdGgKCiAgcHVz
aCAiZGhjcC1vcHRpb24gV0lOUyAxMC4xNzQuMC41MyIKICBwdXNoICJkaGNwLW9wdGlvbiBXSU5T
IDEwLjE3NC4wLjU0IgogIHB1c2ggImRoY3Atb3B0aW9uIE5UUCAxMC4xNzQuMC41NSIKCmEgbGF0
ZXIgUFVTSF9VUERBVEUgb2YgImRoY3Atb3B0aW9uIFdJTlMgMTAuMTc0LjAuOTkiIG1hZGUgdGhl
IGNsaWVudApwYXNzICJmb3JlaWduX29wdGlvbl8xPWRoY3Atb3B0aW9uIFdJTlMgMTAuMTc0LjAu
OTkiIGFuZAoiZm9yZWlnbl9vcHRpb25fMj1kaGNwLW9wdGlvbiBXSU5TIDEwLjE3NC4wLjU0IiB0
byAtLXVwLiBBZnRlciBhCiItZGhjcC1vcHRpb24iIHVwZGF0ZSwgZm9yZWlnbl9vcHRpb25fMiB3
aXRoIHRoZSBvbGQgV0lOUyBzZXJ2ZXIgd2FzCnN0aWxsIHBhc3NlZC4KCldhbGsgdGhlIGxpc3Qg
d2l0aCBhIHBvaW50ZXIgdG8gdGhlIGxpbmsgaW5zdGVhZCwgYW5kIG9ubHkgYWR2YW5jZSBpdApw
YXN0IGl0ZW1zIHRoYXQgYXJlIGtlcHQuIEFsc28gZnJlZSB0aGUgcmVtb3ZlZCBpdGVtcyB3aGVu
IHRoZSBlbnYgc2V0Cm93bnMgdGhlbSAoZ2MgPT0gTlVMTCwgYXMgZm9yIGMtPmMyLmVzKSwgbGlr
ZSBlbnZfc2V0X2RlbCgpIGRvZXM7IHRoZXkKdXNlZCB0byBiZSBsZWFrZWQgb24gZXZlcnkgdXBk
YXRlLgoKVGVzdGVkIHdpdGggYSBzZXJ2ZXIgYW5kIGNsaWVudCBvbiAxMjcuMC4wLjEgYW5kIGFu
IC0tdXAgc2NyaXB0IHRoYXQKbG9ncyBmb3JlaWduX29wdGlvbl8qOiBhZnRlciB0aGUgdXBkYXRl
IG9ubHkgdGhlIG5ldyB2YWx1ZXMgYXJlIGxlZnQsCmZvciB1cGRhdGUgYW5kIGZvciByZW1vdmFs
LCBhbmQgYW4gQVNhbiBidWlsZCByZXBvcnRzIG5vIGxlYWtzLgoKR2l0SHViOiBjbG9zZXMgT3Bl
blZQTi9vcGVudnBuIzExNzQKQXNzaXN0ZWQtYnk6IENsYXVkZSBDb2RlOmNsYXVkZS1vcHVzLTUt
NQpTaWduZWQtb2ZmLWJ5OiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNvbT4K
LS0tCiBzcmMvb3BlbnZwbi9vcHRpb25zLmMgfCA0NSArKysrKysrKysrKysrKysrKysrKysrKyst
LS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKSwgMjAg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vb3B0aW9ucy5jIGIvc3JjL29w
ZW52cG4vb3B0aW9ucy5jCmluZGV4IDIzMjI2ZjAuLjFmM2VjMTAgMTAwNjQ0Ci0tLSBhL3NyYy9v
cGVudnBuL29wdGlvbnMuYworKysgYi9zcmMvb3BlbnZwbi9vcHRpb25zLmMKQEAgLTEwMTQsMzQg
KzEwMTQsMzkgQEAgc2V0ZW52X2ZvcmVpZ25fb3B0aW9uKHN0cnVjdCBvcHRpb25zICpvLCBjb25z
dCBjaGFyICpvcHRpb24sIGNvbnN0IGNoYXIgKnZhbHVlLAogCiAjaWYgIWRlZmluZWQoVEFSR0VU
X0FORFJPSUQpCiBzdGF0aWMgdm9pZAotZGVsZXRlX2FsbF9kaGNwX2ZvKHN0cnVjdCBvcHRpb25z
ICpvLCBzdHJ1Y3QgZW52X2l0ZW0gKipsaXN0KQorZGVsZXRlX2FsbF9kaGNwX2ZvKHN0cnVjdCBv
cHRpb25zICpvLCBzdHJ1Y3QgZW52X3NldCAqZXMpCiB7Ci0gICAgc3RydWN0IGVudl9pdGVtICpj
dXJyZW50LCAqcHJldjsKKyAgICBBU1NFUlQoZXMpOwogCi0gICAgQVNTRVJUKGxpc3QpOworICAg
IHN0cnVjdCBlbnZfaXRlbSAqKmxpbmsgPSAmZXMtPmxpc3Q7CiAKLSAgICBmb3IgKGN1cnJlbnQg
PSAqbGlzdCwgcHJldiA9IE5VTEw7IGN1cnJlbnQgIT0gTlVMTDsgY3VycmVudCA9IGN1cnJlbnQt
Pm5leHQpCisgICAgd2hpbGUgKCpsaW5rKQogICAgIHsKKyAgICAgICAgc3RydWN0IGVudl9pdGVt
ICpjdXJyZW50ID0gKmxpbms7CisgICAgICAgIGNvbnN0IGNoYXIgKnZhbHVlID0gTlVMTDsKKwog
ICAgICAgICBpZiAoIXN0cm5jbXAoY3VycmVudC0+c3RyaW5nLCAiZm9yZWlnbl9vcHRpb25fIiwg
c2l6ZW9mKCJmb3JlaWduX29wdGlvbl8iKSAtIDEpKQogICAgICAgICB7Ci0gICAgICAgICAgICBj
b25zdCBjaGFyICp0bXBfdmFsdWUgPSBzdHJjaHIoY3VycmVudC0+c3RyaW5nLCAnPScpOwotICAg
ICAgICAgICAgaWYgKHRtcF92YWx1ZSAmJiArK3RtcF92YWx1ZSkKKyAgICAgICAgICAgIHZhbHVl
ID0gc3RyY2hyKGN1cnJlbnQtPnN0cmluZywgJz0nKTsKKyAgICAgICAgfQorCisgICAgICAgIGlm
ICh2YWx1ZSAmJiAhc3RybmNtcCh2YWx1ZSArIDEsICJkaGNwLW9wdGlvbiAiLCBzaXplb2YoImRo
Y3Atb3B0aW9uICIpIC0gMSkpCisgICAgICAgIHsKKyAgICAgICAgICAgIC8qIFVubGluayB0aGUg
aXRlbSBhbmQga2VlcCBsaW5rIHBvaW50aW5nIGF0IHRoZSBsaXZlCisgICAgICAgICAgICAgKiBw
cmVkZWNlc3Nvciwgc28gdGhlIG5leHQgaXRlbSBpcyBjaGVja2VkIGFzIHdlbGwuICovCisgICAg
ICAgICAgICAqbGluayA9IGN1cnJlbnQtPm5leHQ7CisgICAgICAgICAgICBvLT5mb3JlaWduX29w
dGlvbl9pbmRleC0tOworICAgICAgICAgICAgaWYgKCFlcy0+Z2MpCiAgICAgICAgICAgICB7Ci0g
ICAgICAgICAgICAgICAgaWYgKCFzdHJuY21wKHRtcF92YWx1ZSwgImRoY3Atb3B0aW9uICIsIHNp
emVvZigiZGhjcC1vcHRpb24gIikgLSAxKSkKLSAgICAgICAgICAgICAgICB7Ci0gICAgICAgICAg
ICAgICAgICAgIGlmIChwcmV2KQotICAgICAgICAgICAgICAgICAgICB7Ci0gICAgICAgICAgICAg
ICAgICAgICAgICBwcmV2LT5uZXh0ID0gY3VycmVudC0+bmV4dDsKLSAgICAgICAgICAgICAgICAg
ICAgfQotICAgICAgICAgICAgICAgICAgICBlbHNlCi0gICAgICAgICAgICAgICAgICAgIHsKLSAg
ICAgICAgICAgICAgICAgICAgICAgICpsaXN0ID0gY3VycmVudC0+bmV4dDsKLSAgICAgICAgICAg
ICAgICAgICAgfQotICAgICAgICAgICAgICAgICAgICBvLT5mb3JlaWduX29wdGlvbl9pbmRleC0t
OwotICAgICAgICAgICAgICAgIH0KKyAgICAgICAgICAgICAgICBzZWN1cmVfbWVtemVybyhjdXJy
ZW50LT5zdHJpbmcsIHN0cmxlbihjdXJyZW50LT5zdHJpbmcpKTsKKyAgICAgICAgICAgICAgICBm
cmVlKGN1cnJlbnQtPnN0cmluZyk7CisgICAgICAgICAgICAgICAgZnJlZShjdXJyZW50KTsKICAg
ICAgICAgICAgIH0KICAgICAgICAgfQotICAgICAgICBwcmV2ID0gY3VycmVudDsKKyAgICAgICAg
ZWxzZQorICAgICAgICB7CisgICAgICAgICAgICBsaW5rID0gJmN1cnJlbnQtPm5leHQ7CisgICAg
ICAgIH0KICAgICB9CiB9CiAjZW5kaWYgLyogaWYgIWRlZmluZWQoVEFSR0VUX0FORFJPSUQpICov
CkBAIC0zNjQ0LDcgKzM2NDksNyBAQCByZXNldF9kaGNwX29wdGlvbnMoc3RydWN0IG9wdGlvbnMg
Km9wdGlvbnMsIHN0cnVjdCBlbnZfc2V0ICplcykKICAgICBvLT5odHRwX3Byb3h5ID0gTlVMTDsK
ICNlbmRpZgogI2Vsc2UgIC8qIGlmIGRlZmluZWQoX1dJTjMyKSB8fCBkZWZpbmVkKFRBUkdFVF9B
TkRST0lEKSAqLwotICAgIGRlbGV0ZV9hbGxfZGhjcF9mbyhvcHRpb25zLCAmZXMtPmxpc3QpOwor
ICAgIGRlbGV0ZV9hbGxfZGhjcF9mbyhvcHRpb25zLCBlcyk7CiAjZW5kaWYgLyogaWYgZGVmaW5l
ZChfV0lOMzIpIHx8IGRlZmluZWQoVEFSR0VUX0FORFJPSUQpICovCiB9CiAKLS0gCjIuNDMuMAoK
--00000000000023cc4506629a6830
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--00000000000023cc4506629a6830
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--00000000000023cc4506629a6830--

