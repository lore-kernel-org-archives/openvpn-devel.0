Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E95606A327
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MUhZZYq0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FzY+wJ+U;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GV6T6a51;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3SJFToA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:From:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=J8Dk2flxnvIY5+KQiyhbaebwb5801pELQqM+dJdKrZw=; b=MUhZZYq0pdqjUjvpA1AVJVxjRW
	9LH9vCwZFr5aocgPmAFY9x79rPjmFTvBU3aSmfl0ZqSgh+RhK/Ty5Ujzf9DSL877L4yCUMuNNFVxn
	9yMBKkdE/TX+4TL2JDv09aHHgZbdAxeg5j1hsyYFAJmlenwRRDpeFp3sNjCVm12J0GYY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc8i0-000000005FH-3Gvk;
	Fri, 11 Dec 2026 22:03:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xc8hX-000000005DH-1COI
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 22:02:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fFccvFiSp2yJBXui4HDsveI05oE2yiSi/dpI+NTWwBE=; b=FzY+wJ+UX1oUonleo8yZcdQ/lG
 rrz+aunEye6MidNfcPhvoUCNC2nEmN+1X9n/Acba4hS8P2+5V4rcgfDV46de5iZ5uq/r8YE2UkNKD
 y2bDFNZJT92e18dNEYkk0IkzCHs5x0LK+rdulMc6x+7GySG/SUdwQ2QDgWeF/PKl3TRw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fFccvFiSp2yJBXui4HDsveI05oE2yiSi/dpI+NTWwBE=; b=GV6T6a51enaRECIlaYaoSt4kjy
 4ytVqRT828s+cdUT1FKliJnSQS5OEMmpLJQ8o9Rhe13x2/vAUXhAd7tTSPpCTOWQSzmp7wLBfFSvM
 44rVkGTFtOOv20Hg1XB/JeBxj9PDHv49eQZD5fkUjuZHC4f8rjnz24/MHhkjupLe5d3Y=;
Received: from mail-ed1-f52.google.com ([209.85.208.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc8hV-000000002Ve-3XUl for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 22:02:51 +0000
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fffso1575800a12.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 14:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797026563; cv=none;
 d=google.com; s=arc-20260327;
 b=Mo0tdjXTKnZNzvpLhe3Z5w8m0gRhZDdw9laHq52LK9ZGlgeLlA4r9ZX6HpN50x0u8z
 13H7U9zYa9i+AhCgTnJW0EBzmhJaKrx+Jda6CCvckSLoPePuF9PMkxNaj71s0WWIYsbV
 AezEmAvQ+8IGjYMEGY+o6ruAPlbtg8AcV1Q1v5ejll/vWofW1K0XW1WZi4kSJGJha2cD
 Fywh/t0J8D9LaO0HxuHRU8+IgZAsh/Cz6Ok0tIy4jSV6NI/gG4XLrSmvtEPXCf4a5W6w
 doIGCw6P/Z8D0dfanS3rnbtYfkmIRhOExKfcFPBRRQQxSZUDtQK6gzxYcI6kfigOtjoN
 TWaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=fFccvFiSp2yJBXui4HDsveI05oE2yiSi/dpI+NTWwBE=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=o6aYzOU1MnjpELm/HL/pIgPnpn8tSrRb8wuziopyxRLAZ5tUCnssM2mLvkVRox+19w
 8uxpULcHwarAWjZ4ORQ+td0vjoaaTbk4hLWSDcpSG6m63bQJ74KSuB3KO43K4fZ40Vkm
 5/NA3QXnj3gRSim6LAUZg+k0WRUAL5zxyPoWmSdv1O6VsDvYf4T4xwRof2PzpFIkZims
 djeJEJD9Zgq1+fbUBAtu5A+Sz4IgOaQq4P/0BhHBWEfg+t1XL5HDkZx1xwy6JL0kvpdj
 sjtCHlXWGTm445qS8XEDftqPJk83s5AjqbUwatbE1fdBn2mptPVRxixIg34n/cHIQz8Y
 akow==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797026563; x=1797631363; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fFccvFiSp2yJBXui4HDsveI05oE2yiSi/dpI+NTWwBE=;
 b=F3SJFToAvorYHOzsyBafC0mKaLraiIo6HdgPwzFQeLl5RTbPxcRc7GIwXwfTxO92he
 zFbOa9jUxXaVGdECDGgRyWQ+I/KtItBYHtLUCbzRYq45bHPuRPEYJq8Dtx1t7bHilrqj
 GpcG25NIODsqxm6eSjjRfMprmB2txcyhPCnWt8coPFbdB6Ksk21pliYkK6rFWVw6KSY1
 UgZa+iIyAYx6wqfC3sqFKeRz4F4UJjPcxKum6a0flNSPwLyFFzZErtSuyLxhKvyquYQg
 kMbwEyMZzNvmvwn65eSgoLdklrhK2gUzR9hG3ZSX3XpIgvatweNtYv82G33Jh3vLYu7G
 2cBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797026563; x=1797631363;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fFccvFiSp2yJBXui4HDsveI05oE2yiSi/dpI+NTWwBE=;
 b=ECEjl/CGv3qTLg4ssg5zmmpwlsAYMbxWL8e97rdtJeJ3m1e9xxJpbCcpsDZXQGL1Fb
 gG56+EDKn6eNi7X61QP5NBzksSF91ITugVOGrlTNA2nZSXkctDG+cisLpVP2EKetrboK
 fuh0iOXy4m4ypzM/WSIYCIA0KWsAVgJgB14NJuLtTUhytINCgOWJ5mmfhQeZZDMIiJGq
 MRyRcPL463eGI7UZ8km5DSjEzHAsJbZ4tgkLD/XaSnjxFVU1nnTnlEr7qW+IfthYeSQt
 coouSDD9ZXr3dXFYNOyasiM20W3pV0nMO0Il8u+WcwRP/cACwvYRUSFVf9UnM+kCaZLc
 Bdxw==
X-Gm-Message-State: AB4q+uEIAwlKo2Nn/BQVtlPTncEG4axne020klacQgKoRwn/IrHrzRW6
 ivlUYDiaPv4gxTudtmcywtaO/4biR/swUT1D5wDsCM9Scw2QuVBuolyIyz3vjNAFcw5oddVEnwU
 WaDgZcJuFcn5S9uODovCO43JL4mkxCBZi/w==
X-Gm-Gg: AZFdTZfIUdNRMyPyxTRThHHpk4ZrsvVTvKWYC7UyVjiXkZQAC4vZ6AvLVxHtiWsLu0j
 ev6gVov+s+BTyDnsvZavkxdeH/FWPvuCcp/2HSzAYbXs6mpnNguI1qHFpj71Q2gUbuMww8niUxR
 WVe2naghYwDATpvXnzOqydgPF2Z0wW0OZ0aDeMfX+FIKZ16D9TkqPE4jL+/ILgbPRzlEyf0KkbK
 /xJpHiyAIqy4Hjoousy/pw3/ABxoxHa5bdDSxH8Eb8tvfmxknJGPl76iZnY5y0+AKvXPFfCzLw+
 K1Ygow9R5uBKKupxWjFINjAh66AKOnItJaV50AT4kF1+yzD4KqstiHT65wYQPzN3R24Q8K9oiYZ
 j9XzcOXwRi4qKp762QAxdkiLTf+3wOSYbWFCAzpbuSIkuwkq5yhkZ/1Z8suyNjMCwLQ==
X-Received: by 2002:a05:6402:4508:b0:6bc:6dae:9b6f with SMTP id
 4fb4d7f45d1cf-6c16e3e5ee6mr2434739a12.42.1797026563054; Fri, 11 Dec 2026
 14:02:43 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 14:02:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Robson Pereira <robsonapwork@gmail.com>
Date: Fri, 11 Dec 2026 14:02:40 -0800
X-Gm-Features: Aa3M54q3KYmBRqPn3uTpEWQ0BQnD-q8nutt3_bS7vNOM0RFEFf67nk1pLOTPCi4
Message-ID: <CAKcchav=Rc3mKZ5H-ag8Vw18whcNN=FD+tQSMscaSMuEppJMCg@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="000000000000f1a0ad066262d991"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc8hV-000000002Ve-3XUl
Subject: [Openvpn-devel] [PATCH] options: let a later --crl-verify reset
 directory mode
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

--000000000000f1a0ad066262d991
Content-Type: multipart/alternative; boundary="000000000000f1a0aa066262d98f"

--000000000000f1a0aa066262d98f
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is a small fix for GitHub #1177. "crl-verify <dir> dir" followed by
"crl-verify crl.pem" keeps dir mode, so the CRL file is never loaded.
Usually that only makes OpenVPN refuse to start, but if crl.pem has an
execute bit, revoked certificates are accepted.

I reproduced it on current master with a p2p server and client
(--dev null) and a revoked client cert; with the patch the last
--crl-verify wins and the revoked client is rejected. The commit message
has the details. make check passes here, apart from t_net, which needs a
dummy interface my test box doesn't have.

(I had a fix for #1172 too, but Max's Gerrit change 2416 already covers
it, so I'm leaving that one to him.)

The patch is attached (git format-patch) so my mail client can't mangle
it. I can send it through Gerrit instead if that's easier. It was written
with help from Claude, as the Assisted-by line says.

Robson

--000000000000f1a0aa066262d98f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>Here is a small fix for GitHub #11=
77. &quot;crl-verify &lt;dir&gt; dir&quot; followed by<br>&quot;crl-verify =
crl.pem&quot; keeps dir mode, so the CRL file is never loaded.<br>Usually t=
hat only makes OpenVPN refuse to start, but if crl.pem has an<br>execute bi=
t, revoked certificates are accepted.<br><br>I reproduced it on current mas=
ter with a p2p server and client<br>(--dev null) and a revoked client cert;=
 with the patch the last<br>--crl-verify wins and the revoked client is rej=
ected. The commit message<br>has the details. make check passes here, apart=
 from t_net, which needs a<br>dummy interface my test box doesn&#39;t have.=
<br><br>(I had a fix for #1172 too, but Max&#39;s Gerrit change 2416 alread=
y covers<br>it, so I&#39;m leaving that one to him.)<br><br>The patch is at=
tached (git format-patch) so my mail client can&#39;t mangle<br>it. I can s=
end it through Gerrit instead if that&#39;s easier. It was written<br>with =
help from Claude, as the Assisted-by line says.<br><br>Robson</div></body><=
/html>

--000000000000f1a0aa066262d98f--
--000000000000f1a0ad066262d991
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-options-let-a-later-crl-verify-reset-directory-mode.patch"
Content-Disposition: attachment; 
	filename="0001-options-let-a-later-crl-verify-reset-directory-mode.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 4b8c27abd5115eb8_0.1

RnJvbSAwMDI5NTE2YjE0M2FhODE0ZjY4N2FhNGYwNGVlZTI2ZWQ1ZTIyODNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogVHVlLCA4IERlYyAyMDI2IDE3OjM5OjI5ICswMDAwClN1YmplY3Q6IFtQQVRDSF0g
b3B0aW9uczogbGV0IGEgbGF0ZXIgLS1jcmwtdmVyaWZ5IHJlc2V0IGRpcmVjdG9yeSBtb2RlCgoi
Y3JsLXZlcmlmeSA8ZGlyPiBkaXIiIHNldHMgU1NMRl9DUkxfVkVSSUZZX0RJUiwgYnV0IGEgbGF0
ZXIKImNybC12ZXJpZnkgPGZpbGU+IiBvbmx5IHJlcGxhY2VkIHRoZSBwYXRoIGFuZCBrZXB0IHRo
ZSBmbGFnLiBPcGVuVlBOCnRoZW4gdHJlYXRlZCB0aGUgQ1JMIGZpbGUgYXMgYSBDUkwgZGlyZWN0
b3J5OiB0aGUgZmlsZSB3YXMgbmV2ZXIKbG9hZGVkLCBhbmQgdGhlIHBlci1jZXJ0aWZpY2F0ZSBs
b29rdXAgb2YgIjxmaWxlPi88c2VyaWFsPiIgYWx3YXlzCmZhaWxzLCB3aGljaCB2ZXJpZnlfY2hl
Y2tfY3JsX2RpcigpIHRha2VzIGFzICJub3QgcmV2b2tlZCIuCgpJbiBtb3N0IHNldHVwcyB0aGUg
c3RhcnR1cCBhY2Nlc3MgY2hlY2sgY2F0Y2hlcyB0aGlzLCBiZWNhdXNlIGl0CndhbnRzIHRoZSAi
ZGlyZWN0b3J5IiB0byBiZSBleGVjdXRhYmxlLCBzbyBPcGVuVlBOIHJlZnVzZXMgdG8gc3RhcnQK
d2l0aCBhIGNvbmZ1c2luZyBlcnJvci4gSWYgdGhlIENSTCBmaWxlIGhhcHBlbnMgdG8gaGF2ZSBh
biBleGVjdXRlCmJpdCwgT3BlblZQTiBzdGFydHMgYW5kIGFjY2VwdHMgcmV2b2tlZCBjZXJ0aWZp
Y2F0ZXMuCgpDbGVhciB0aGUgZmxhZyBmb3IgZXZlcnkgLS1jcmwtdmVyaWZ5LCBzbyB0aGUgbGFz
dCBvbmUgd2lucywgbW9kZQppbmNsdWRlZC4KClRlc3RlZCB3aXRoIGEgcDJwIFRMUyBzZXJ2ZXIg
YW5kIGNsaWVudCAoLS1kZXYgbnVsbCkgYW5kIGEgcmV2b2tlZApjbGllbnQgY2VydGlmaWNhdGU6
IHdpdGggImNybC12ZXJpZnkgPGRpcj4gZGlyIiBmb2xsb3dlZCBieQoiY3JsLXZlcmlmeSBjcmwu
cGVtIiwgT3BlblZQTiB1c2VkIHRvIHJlZnVzZSB0byBzdGFydCwgb3IsIHdpdGgKY3JsLnBlbSBt
YWRlIGV4ZWN1dGFibGUsIGFjY2VwdGVkIHRoZSByZXZva2VkIGNsaWVudC4gTm93IGl0IHN0YXJ0
cywKbG9hZHMgY3JsLnBlbSBhbmQgcmVqZWN0cyB0aGUgcmV2b2tlZCBjbGllbnQgd2hpbGUgc3Rp
bGwgYWNjZXB0aW5nIGEKdmFsaWQgb25lLiBBIHNpbmdsZSAtLWNybC12ZXJpZnksIGFuZCBmaWxl
IGZvbGxvd2VkIGJ5IGRpciwgYmVoYXZlIGFzCmJlZm9yZS4KCkdpdEh1YjogY2xvc2VzIE9wZW5W
UE4vb3BlbnZwbiMxMTc3CkFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUtb3B1cy01LTUK
U2lnbmVkLW9mZi1ieTogUm9ic29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+Ci0t
LQogc3JjL29wZW52cG4vb3B0aW9ucy5jIHwgMiArKwogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL29wdGlvbnMuYyBiL3NyYy9vcGVudnBu
L29wdGlvbnMuYwppbmRleCBmM2FiZDU5Li41NThiNjk5IDEwMDY0NAotLS0gYS9zcmMvb3BlbnZw
bi9vcHRpb25zLmMKKysrIGIvc3JjL29wZW52cG4vb3B0aW9ucy5jCkBAIC03MzA2LDYgKzczMDYs
OCBAQCBhZGRfb3B0aW9uKHN0cnVjdCBvcHRpb25zICpvcHRpb25zLCBjaGFyICpwW10sIGJvb2wg
aXNfaW5saW5lLCBjb25zdCBjaGFyICpmaWxlLAogICAgIGVsc2UgaWYgKHN0cmVxKHBbMF0sICJj
cmwtdmVyaWZ5IikgJiYgcFsxXSAmJiAoKHBbMl0gJiYgc3RyZXEocFsyXSwgImRpciIpKSB8fCAh
cFsyXSkpCiAgICAgewogICAgICAgICBWRVJJRllfUEVSTUlTU0lPTihPUFRfUF9HRU5FUkFMIHwg
T1BUX1BfSU5MSU5FKTsKKyAgICAgICAgLyogdGhlIGxhc3QgLS1jcmwtdmVyaWZ5IHdpbnMsIGlu
Y2x1ZGluZyBpdHMgbW9kZSAqLworICAgICAgICBvcHRpb25zLT5zc2xfZmxhZ3MgJj0gflNTTEZf
Q1JMX1ZFUklGWV9ESVI7CiAgICAgICAgIGlmIChwWzJdICYmIHN0cmVxKHBbMl0sICJkaXIiKSkK
ICAgICAgICAgewogICAgICAgICAgICAgb3B0aW9ucy0+c3NsX2ZsYWdzIHw9IFNTTEZfQ1JMX1ZF
UklGWV9ESVI7Ci0tIAoyLjQzLjAKCg==
--000000000000f1a0ad066262d991
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--000000000000f1a0ad066262d991
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--000000000000f1a0ad066262d991--

