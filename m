Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D6E606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Zj9tzotl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Dnn5wMR0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W0NHNZI1;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYK2AT1Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:From:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=14dJ6oXpjpB8rhzgd7BlpNvxBb+8Ek/RnApoYqMD9zU=; b=Zj9tzotllSHMpwkKzFWidIJWaE
	FZFcvXoxS5F8jAINezJEYA6P8uSZNXMNiXPfZiKxa68AkY1I6xWrulVj2cVzb21Gjnky0VhUScViH
	Nmfxv6gidTQmeZ0fPN3D6leWv3k7SP0dCr6DX3Q0AUTvrfpHuenPtO++APPeXR7cQcOk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xik6V-0000000047l-07dB;
	Wed, 30 Dec 2026 03:11:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xik6T-0000000047e-2s6W
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 03:11:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MGWRjHxdE3IdapY4pkhBO1rVPjOXiG5Fvq3XI4TJKwk=; b=Dnn5wMR0mMsVDyleD4KrFaH0ed
 HVZgPJV3TjLLfrT2d6MpAQVxedV28UrER/E4iXDhm+MNdIn4HSMo5nRQrZ+iR5lW7ukfnYFAd9Bx4
 l+4M1/OSuaadVPRAgrcBz6dqCfIGPjE9q4iS2+iN9CBn4JglTH2uqHGi0R5eU7KOAjyA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MGWRjHxdE3IdapY4pkhBO1rVPjOXiG5Fvq3XI4TJKwk=; b=W0NHNZI1lTAnwc3WCsuyH9TP7i
 gElnpYRVDBkkoUHSrvWKYUUuihuj9SsbQ162Lr2Aky5EUYjqtXPI0m3eOANT20lUtEFDslgZ5O+aS
 HWlY3QznkSBEP/sVfbV4QHLTqv21cuDkqr0MfLKyaIm7wnuOCZK/UYr+i11hAbrqoNSs=;
Received: from mail-ed1-f52.google.com ([209.85.208.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xik6T-000000004zE-0j7V for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 03:11:53 +0000
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso6593969a12.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 19:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798600306; cv=none;
 d=google.com; s=arc-20260327;
 b=kA1jePUL6zbFRO+3qWSqFkNZUWA2MxBfmx2c2BgCek4Hd2nziNoG4TvGhYicePHbif
 FkGsRvVo5L7UsTJpzX6JnZ/DQdVjgKb2WWRip1SaxiQ5qjB1rlXiDq2tnA2pgraLfyEC
 97qCzBMMIn6J5PxWW2ay91DYrqyiXW8UQtFG2ECSw2L0w1+Rm1TapZYw4sCS9KsZM3cF
 6/1Nw29YiDNm70N28Mexkgf2C9FwVeKaNK8dJ7PcPgWvGoSYKdiDPTaX4CpPEczmGodQ
 xA2XAUYSxGtWuwpzkjFAFVSWBUEJ5MO4FcpjRPI5Z/ijTqg5fmotcwPo7PdcE49jKnBD
 syTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=MGWRjHxdE3IdapY4pkhBO1rVPjOXiG5Fvq3XI4TJKwk=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=nrzsSWCnAm1p5SalR4lGA3HsqdNLTy/DC+dfD7LKin/WCeCCTuvobAkJdF/+8b4cTi
 6LxOu+tzO974xIjm0QSMuWuWanxEEoSVSjR3vulxso1TiFd93UmSxvgz8dDEl3Vnj26j
 A/St6htwgLHgUGoVaDRF3o9juLjO3VhDOu9l+GgqaS0rqOUJtloroEQ+OTB1XwvE7xfH
 lFR+q+1H9JHaTB9bv/ix6uE69lp0qaPjQaS8OgTUQCmKSUEfP4IeIaCMqV1nES34kLZ9
 poWZR8MXiHXUjAOkp2+ED4DFMOujAHw84FeOGReGm/m7TJgQ0aokjd84MQMIZIaEr1Pe
 hVsA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798600306; x=1799205106; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MGWRjHxdE3IdapY4pkhBO1rVPjOXiG5Fvq3XI4TJKwk=;
 b=nYK2AT1ZLuDULBeT9JwJf+MOjXvWDYj0chf/FPmQ+4eDHEDWvd65vhvMQ/Mvn0ys38
 umz7lVZWn2PW33+QcdIrrddcz5SYx1FNZ3RPJ3YN5RHsAwKpfmg2Nh84HK0kKsZ5XdJL
 Ap0uRCqJwzJgvI6VxaJHJ6FoLgEdzsCRSWv1Leiy7UCsNL1EFF9ZDkTkUXajdzSluoEQ
 YAH9gxpAiFGmqTo29dDWOG1ZjGN5EiqjjbCfSYFbZuSWsI0LJMgIU5ZUCLsWSUYxACLM
 0O699vtRB4hGgpfcc+M359ofdckG2nRjq3Vn01VLNgdUMl+jZsZ+5uRKSM/14V5YojTy
 lDMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798600306; x=1799205106;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MGWRjHxdE3IdapY4pkhBO1rVPjOXiG5Fvq3XI4TJKwk=;
 b=fubzeMgnCSzz4dFmteSZDBJhGspsio/otFV0fesbWDBZdtqKcrIPDGe/1N8CE4r2lm
 akZ64FrGyeC9OPiPftL5ImvMIL9iogSBjHHwQ9f2mRny8E1RmjdQF2wqt7NG0p4G47z/
 j+COFdeDjlH/ExQ1MOeMW91FvDiL3y/fmePuhkov6VM0Jh89ASu8gFMI+qUVTSsdidSS
 17pkcPZZl+w/sWHUOFmLI1AViE5ZgyZ3Mxaj0Dfayi90MNUem+UlgqVm6dT/+pZ26EJT
 qeY+D1nnFbNRUtXUMzQRVxPvMXv29Vvsg10Os1V7o5fSP2oPbmrZ1ph21VIJUOqT+9aX
 WC5w==
X-Gm-Message-State: AB4q+uEr8zBFQqOzHanJEIKC44h3n/RiN8syPlwVYaC9/1owpocEJwq8
 1irH3lgg+Q/6zAZIO/L09P+G87PaOkOgfrxS3m7CLenIF2m8G4lbg2TR1Vs0tbVQai4ES3k8YKR
 j62dc1+YCwhaWhWSfkKlu+xeD6HyLcAYmPA==
X-Gm-Gg: AZFdTZf14iVPj+e9D34jdVHmHSD3qlLTr+1YE5ig/MmQX+4dNBW158DRshbluOjpr7m
 IRRVC9JC//H/hG8Dg1+1R9SMuAxoG6zc6qn4T/Ag167mfbRUHz8EMmPp9LHIJVK/rS+52Ktcblm
 vu15V5Pr+JL90ySHz+M+W/z7AFw4WiRGLDGzLgdXx7h5Vo5Ij4no3i68JJnF+jHqGh/V5HEr/hr
 0cfS+4q4XGDIU6dT/KkrqXPZB7FzxtuMPyy7dRYZSYBAZFRGVIsqq5p1Y26hkokBfXj3C4H86dh
 TO58nS1QLFmP2j77RRnno6ulb9CQT28VHuybBFE4jJxVlWCozAsX50rRIh1ATWdHi2ElifmW40z
 mAF5He6r9hMVuMT4empC9r41REP59cP67CAznXbG5b4urxWWOv2huP5EkpO4=
X-Received: by 2002:a05:6402:4145:b0:6ba:4ca9:86b7 with SMTP id
 4fb4d7f45d1cf-6d2ffabd41cmr13061969a12.21.1798600306506; Tue, 29 Dec 2026
 19:11:46 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 21:11:45 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Robson Pereira <robsonapwork@gmail.com>
Date: Tue, 29 Dec 2026 21:11:45 -0600
X-Gm-Features: Aa3M54rS-kgqn8JL00RZLAhJtqR-f4o8CQuy0NztaaGp0he5pl6SLAoVF0O1yOo
Message-ID: <CAKcchavpQj66zx6Fej1+_Vine+=JEcjRMXuTsjtJtSTsKJ2f9g@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="0000000000005cf5de0663d14462"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xik6T-000000004zE-0j7V
Subject: [Openvpn-devel] [PATCH] socks: reconnect through the proxy with UDP
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005cf5de0663d14462
Content-Type: multipart/alternative; boundary="0000000000005cf5dd0663d14460"

--0000000000005cf5dd0663d14460
Content-Type: text/plain; charset="UTF-8"

Hi,

this is for GitHub #379 and #662: with --socks-proxy and UDP, a client that
restarts after ping-restart or a pushed restart opens its SOCKS control
connection to the VPN server instead of the proxy.

So it contacts the VPN server directly, which the proxy is there to avoid.
Normally the client then recovers, but with --persist-remote-ip it keeps
trying the VPN server and never gets back.

The cause is that the VPN server's addresses replace the proxy's in
remote_list and then survive the restart. The patch drops them when the
socket is closed.

To reproduce it: connect over UDP through a SOCKS5 proxy with
--ping-restart 4, then stop the server process for a few seconds. The client
log shows "Attempting to establish TCP connection with" the VPN server's
address. With the patch it shows the proxy's address.

The first patch is for master and applies to release/2.7 as well. 2.6 needs
its own version, which is the second one. Both are attached (git
format-patch) so my mail client can't mangle them. Claude wrote and tested
them, as the Assisted-by lines say.

Robson

--0000000000005cf5dd0663d14460
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>this is for GitHub #379 and #662: =
with --socks-proxy and UDP, a client that<br>restarts after ping-restart or=
 a pushed restart opens its SOCKS control<br>connection to the VPN server i=
nstead of the proxy.<br><br>So it contacts the VPN server directly, which t=
he proxy is there to avoid.<br>Normally the client then recovers, but with =
--persist-remote-ip it keeps<br>trying the VPN server and never gets back.<=
br><br>The cause is that the VPN server&#39;s addresses replace the proxy&#=
39;s in<br>remote_list and then survive the restart. The patch drops them w=
hen the<br>socket is closed.<br><br>To reproduce it: connect over UDP throu=
gh a SOCKS5 proxy with<br>--ping-restart 4, then stop the server process fo=
r a few seconds. The client<br>log shows &quot;Attempting to establish TCP =
connection with&quot; the VPN server&#39;s<br>address. With the patch it sh=
ows the proxy&#39;s address.<br><br>The first patch is for master and appli=
es to release/2.7 as well. 2.6 needs<br>its own version, which is the secon=
d one. Both are attached (git<br>format-patch) so my mail client can&#39;t =
mangle them. Claude wrote and tested<br>them, as the Assisted-by lines say.=
<br><br>Robson</div></body></html>

--0000000000005cf5dd0663d14460--
--0000000000005cf5de0663d14462
Content-Type: text/x-patch; charset="UTF-8"; 
	name="master-0001-socks-reconnect-through-the-proxy.patch"
Content-Disposition: attachment; 
	filename="master-0001-socks-reconnect-through-the-proxy.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: bef2978df0e01e61_0.1

RnJvbSA0Mjg0MDVhNjViNzc3YWM2ZTAxZmNlMWFjMTlmZTRkY2NjNDZhYTVlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAzMCBEZWMgMjAyNiAwMzowNDo0OCArMDAwMApTdWJqZWN0OiBbUEFUQ0hd
IHNvY2tzOiByZWNvbm5lY3QgdGhyb3VnaCB0aGUgcHJveHkgd2l0aCBVRFAKCkZvciBVRFAgb3Zl
ciBTT0NLUywgcGhhc2UyX3NvY2tzX2NsaWVudCgpIHJlcGxhY2VzIHRoZSByZXNvbHZlZAphZGRy
ZXNzZXMgb2YgdGhlIHByb3h5IHdpdGggdGhvc2Ugb2YgdGhlIFZQTiBzZXJ2ZXIuIEEgc29mdCBT
SUdVU1IxIG9uY2UKdGhlIHR1bm5lbCBoYXMgYmVlbiB1cCAoZS5nLiBwaW5nLXJlc3RhcnQsIG9y
IGEgcmVzdGFydCBwdXNoZWQgYnkgdGhlCnNlcnZlcikga2VlcHMgdGhhdCBsaXN0LCBzbyB0aGUg
Y2xpZW50IHRoZW4gb3BlbnMgdGhlIFNPQ0tTIGNvbnRyb2wKY29ubmVjdGlvbiB0byB0aGUgVlBO
IHNlcnZlciBpdHNlbGYsIGJ5cGFzc2luZyB0aGUgcHJveHkuIEl0IGdvZXMgYmFjawp0byB0aGUg
cHJveHkgb25seSBhZnRlciB0aGF0IGZhaWxlZC4gV2l0aCAtLXBlcnNpc3QtcmVtb3RlLWlwIGFu
eQpTSUdVU1IxIGtlZXBzIHRoZSBsaXN0LCBhbmQgdGhlIGNsaWVudCBkb2Vzbid0IHJlY29ubmVj
dCBhdCBhbGwuCgpEcm9wIHRoZSBsaXN0IHdoZW4gY2xvc2luZyB0aGUgc29ja2V0IGlmIGl0IHdh
cyByZXBsYWNlZC4gSWYgdGhlCmNvbm5lY3Rpb24gZmFpbGVkIGJlZm9yZSB0aGF0LCBpdCBzdGls
bCBob2xkcyB0aGUgcHJveHkncyBhZGRyZXNzZXMgYW5kCmlzIGtlcHQsIHNvIHRoZSBuZXh0IG9u
ZSBjYW4gYmUgdHJpZWQuCgpHaXRIdWI6IE9wZW5WUE4vb3BlbnZwbiMzNzkKR2l0SHViOiBPcGVu
VlBOL29wZW52cG4jNjYyCkFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUtb3B1cy01LTYK
U2lnbmVkLW9mZi1ieTogUm9ic29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+Ci0t
LQogc3JjL29wZW52cG4vaW5pdC5jIHwgMTAgKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDEw
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9pbml0LmMgYi9zcmMvb3Bl
bnZwbi9pbml0LmMKaW5kZXggNDczN2VjNGQuLmJiMTE0ZmQwIDEwMDY0NAotLS0gYS9zcmMvb3Bl
bnZwbi9pbml0LmMKKysrIGIvc3JjL29wZW52cG4vaW5pdC5jCkBAIC0zODYxLDYgKzM4NjEsMTYg
QEAgZG9fY2xvc2VfbGlua19zb2NrZXQoc3RydWN0IGNvbnRleHQgKmMpCiB7CiAgICAgaWYgKGMt
PmMyLmxpbmtfc29ja2V0cyAmJiBjLT5jMi5saW5rX3NvY2tldF9vd25lZCkKICAgICB7CisgICAg
ICAgIC8qIFdpdGggVURQIG92ZXIgU09DS1MsIHBoYXNlMl9zb2Nrc19jbGllbnQoKSByZXBsYWNl
cyB0aGUgYWRkcmVzc2VzIG9mCisgICAgICAgICAqIHRoZSBwcm94eSB3aXRoIHRob3NlIG9mIHRo
ZSBWUE4gc2VydmVyIGFuZCBwb2ludHMgcmVtb3RlX2hvc3QgdG8KKyAgICAgICAgICogdGhlIHNl
cnZlci4gRHJvcCB0aGVtLCB0aGUgbmV4dCBjb25uZWN0aW9uIGhhcyB0byBzdGFydCB3aXRoIHRo
ZQorICAgICAgICAgKiBwcm94eSBhZ2Fpbi4gKi8KKyAgICAgICAgY29uc3Qgc3RydWN0IGxpbmtf
c29ja2V0ICpzb2NrID0gYy0+YzIubGlua19zb2NrZXRzWzBdOworICAgICAgICBpZiAoc29jay0+
c29ja3NfcHJveHkgJiYgc29jay0+cmVtb3RlX2hvc3QgPT0gc29jay0+cHJveHlfZGVzdF9ob3N0
KQorICAgICAgICB7CisgICAgICAgICAgICBjbGVhcl9yZW1vdGVfYWRkcmxpc3QoJmMtPmMxLmxp
bmtfc29ja2V0X2FkZHJzWzBdLCBjLT5jMS5kbnNfY2FjaGUpOworICAgICAgICB9CisKICAgICAg
ICAgZm9yIChpbnQgaSA9IDA7IGkgPCBjLT5jMS5saW5rX3NvY2tldHNfbnVtOyBpKyspCiAgICAg
ICAgIHsKICAgICAgICAgICAgIC8qIGluIGRjby13aW4gY2FzZSwgbGluayBzb2NrZXQgaXMgYSB0
dW4gaGFuZGxlIHdoaWNoIGlzCi0tIAoyLjQzLjAKCg==
--0000000000005cf5de0663d14462
Content-Type: text/x-patch; charset="UTF-8"; 
	name="v2.6-0001-socks-reconnect-through-the-proxy.patch"
Content-Disposition: attachment; 
	filename="v2.6-0001-socks-reconnect-through-the-proxy.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: bef2978df0e01e61_0.2

RnJvbSAwNzU1ODBhYTZkZGE1MGQzMTZiMDQwZGY4MzdlMGFlYzc1YWI4YjgzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAzMCBEZWMgMjAyNiAwMzowNToyNyArMDAwMApTdWJqZWN0OiBbUEFUQ0gg
cmVsZWFzZS8yLjZdIHNvY2tzOiByZWNvbm5lY3QgdGhyb3VnaCB0aGUgcHJveHkgd2l0aCBVRFAK
CkZvciBVRFAgb3ZlciBTT0NLUywgcGhhc2UyX3NvY2tzX2NsaWVudCgpIHJlcGxhY2VzIHRoZSBy
ZXNvbHZlZAphZGRyZXNzZXMgb2YgdGhlIHByb3h5IHdpdGggdGhvc2Ugb2YgdGhlIFZQTiBzZXJ2
ZXIuIEEgc29mdCBTSUdVU1IxIG9uY2UKdGhlIHR1bm5lbCBoYXMgYmVlbiB1cCAoZS5nLiBwaW5n
LXJlc3RhcnQsIG9yIGEgcmVzdGFydCBwdXNoZWQgYnkgdGhlCnNlcnZlcikga2VlcHMgdGhhdCBs
aXN0LCBzbyB0aGUgY2xpZW50IHRoZW4gb3BlbnMgdGhlIFNPQ0tTIGNvbnRyb2wKY29ubmVjdGlv
biB0byB0aGUgVlBOIHNlcnZlciBpdHNlbGYsIGJ5cGFzc2luZyB0aGUgcHJveHkuIEl0IGdvZXMg
YmFjawp0byB0aGUgcHJveHkgb25seSBhZnRlciB0aGF0IGZhaWxlZC4gV2l0aCAtLXBlcnNpc3Qt
cmVtb3RlLWlwIGFueQpTSUdVU1IxIGtlZXBzIHRoZSBsaXN0LCBhbmQgdGhlIGNsaWVudCBkb2Vz
bid0IHJlY29ubmVjdCBhdCBhbGwuCgpEcm9wIHRoZSBsaXN0IHdoZW4gY2xvc2luZyB0aGUgc29j
a2V0IGlmIGl0IHdhcyByZXBsYWNlZC4gSWYgdGhlCmNvbm5lY3Rpb24gZmFpbGVkIGJlZm9yZSB0
aGF0LCBpdCBzdGlsbCBob2xkcyB0aGUgcHJveHkncyBhZGRyZXNzZXMgYW5kCmlzIGtlcHQsIHNv
IHRoZSBuZXh0IG9uZSBjYW4gYmUgdHJpZWQuCgpHaXRIdWI6IE9wZW5WUE4vb3BlbnZwbiMzNzkK
R2l0SHViOiBPcGVuVlBOL29wZW52cG4jNjYyCkFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1
ZGUtb3B1cy01LTYKU2lnbmVkLW9mZi1ieTogUm9ic29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0Bn
bWFpbC5jb20+Ci0tLQogc3JjL29wZW52cG4vaW5pdC5jIHwgOSArKysrKysrKysKIDEgZmlsZSBj
aGFuZ2VkLCA5IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9pbml0LmMg
Yi9zcmMvb3BlbnZwbi9pbml0LmMKaW5kZXggYzJjZmQyNDAuLjk1NTdhODAyIDEwMDY0NAotLS0g
YS9zcmMvb3BlbnZwbi9pbml0LmMKKysrIGIvc3JjL29wZW52cG4vaW5pdC5jCkBAIC0zOTE1LDYg
KzM5MTUsMTUgQEAgZG9fY2xvc2VfbGlua19zb2NrZXQoc3RydWN0IGNvbnRleHQgKmMpCiAKICAg
ICBpZiAoYy0+YzIubGlua19zb2NrZXQgJiYgYy0+YzIubGlua19zb2NrZXRfb3duZWQpCiAgICAg
eworICAgICAgICAvKiBXaXRoIFVEUCBvdmVyIFNPQ0tTLCBwaGFzZTJfc29ja3NfY2xpZW50KCkg
cmVwbGFjZXMgdGhlIGFkZHJlc3NlcyBvZgorICAgICAgICAgKiB0aGUgcHJveHkgd2l0aCB0aG9z
ZSBvZiB0aGUgVlBOIHNlcnZlciBhbmQgcG9pbnRzIHJlbW90ZV9ob3N0IHRvCisgICAgICAgICAq
IHRoZSBzZXJ2ZXIuIERyb3AgdGhlbSwgdGhlIG5leHQgY29ubmVjdGlvbiBoYXMgdG8gc3RhcnQg
d2l0aCB0aGUKKyAgICAgICAgICogcHJveHkgYWdhaW4uICovCisgICAgICAgIGlmIChjLT5jMi5s
aW5rX3NvY2tldC0+c29ja3NfcHJveHkKKyAgICAgICAgICAgICYmIGMtPmMyLmxpbmtfc29ja2V0
LT5yZW1vdGVfaG9zdCA9PSBjLT5jMi5saW5rX3NvY2tldC0+cHJveHlfZGVzdF9ob3N0KQorICAg
ICAgICB7CisgICAgICAgICAgICBjbGVhcl9yZW1vdGVfYWRkcmxpc3QoJmMtPmMxLmxpbmtfc29j
a2V0X2FkZHIsICFjLT5vcHRpb25zLnJlc29sdmVfaW5fYWR2YW5jZSk7CisgICAgICAgIH0KICAg
ICAgICAgbGlua19zb2NrZXRfY2xvc2UoYy0+YzIubGlua19zb2NrZXQpOwogICAgICAgICBjLT5j
Mi5saW5rX3NvY2tldCA9IE5VTEw7CiAgICAgfQotLSAKMi40My4wCgo=
--0000000000005cf5de0663d14462
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--0000000000005cf5de0663d14462
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--0000000000005cf5de0663d14462--

