Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C8D606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QCJfCIlO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AOnwKZPw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XokyicH9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KspcGsfV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rb5O/dgZrY9JXT/BohPqofL71VNQ0mW6KNl5qbAJNZ8=; b=QCJfCIlO9VuCWKeFM8oNgzGOTN
	jPynDWcwvFIF1vAzdaVizyis8UycF9h8CMGc+2YDg3Dbb1KlnpmZO2YxBVIyj69LiqTAH+5dQ9SQM
	XViYSArNJrhSTOCEEOtO2t1pE+6nMJb8Et6LITk8/KktVFjJbuMDdPIp/KQkZG1TlDHM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZVD-000000004Gu-2wm5;
	Tue, 15 Dec 2026 20:52:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZVC-000000004Gn-1dZv
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:52:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AFdHg6Z/WQwg9WiT5EuX9LHc4jiTDB3kb6HzONf7RYU=; b=AOnwKZPwkJD2+v4BLljZI6ohkB
 0YrgFDazt9z+1zPSjbw4BsnfAatslf97OBN0SIT8+xxIvXfObyZ55jveSDcG9jmTcLrtv6oEkWyui
 OJ/JcailzeQuWRElZxQPrCMF+5noHAtBkILOQ/nTAxEc8MIcvSPN2RQ2u2ft57JcAkAA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AFdHg6Z/WQwg9WiT5EuX9LHc4jiTDB3kb6HzONf7RYU=; b=XokyicH9nG4DUMo72Cz4TfC8zm
 RAFmNLV1pqRsgMIyG7r1v/PJdFAu6OPFrjptfKhYN3T/jy9Hg88lsZIagoqbwOHvlSOUYzwxU2aPf
 8s+9SaFi/t6Qbasb9MOWvVMOPevh+aEUoJpgotKHBfUUeTQeqEN+8lbbdfSV7zdQgDVE=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZVB-000000005t3-2Qei for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:52:02 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so814291f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797367915; x=1797972715; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AFdHg6Z/WQwg9WiT5EuX9LHc4jiTDB3kb6HzONf7RYU=;
 b=KspcGsfVI+XZ2Wbi0IlZRtSWApBQQOn8b6pEpHMBPPEGLa8r6PJ9YLFIIxe1EQDjyo
 ZsMIj79gnrnXKhBo/HS2QaXxTmBerB9CKN8OisMLFeL0Vqqe+epBQkHX6UZAf4GLyJ7t
 pE9prfbsBCo63yeedRwXLrk65qfBSmrF1Ybwlhzq/bQIF7g6VRUcerSNHa40411jF8Cv
 TdOD2sMFDXQG6/b1qgcS3tC7brI6sbYQjsbFAh4y3gbPhCDk9vXrE8TDACc/DKZCDU08
 9Eekd7Gs3D8nJ6XurXJKHzFh8FMaeBPUzi4SNvgq/cAHUMiwc98eyXJ3uKb5X34WSZ47
 9+mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797367915; x=1797972715;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AFdHg6Z/WQwg9WiT5EuX9LHc4jiTDB3kb6HzONf7RYU=;
 b=uAvCfoX5TJZOIwYJnJMD9qNvkgtzsFnD2ZiyllF7/FQH/0Gm0ntIC5RJwpk0b3ZZK/
 l8NgVCCRferuKwkncLwnoLg/MRKUWCBG7M6x4sXGvDfVp9j77rOCQ6CUOjy26uG4Ot99
 1cKOej4CUgWIj5NfjZaNL/YHltRYPs22OKvys8Wl7b+q/FwloeQ1mU0nHVxstS8VUiL2
 NJEfZu5+LMkuEDokFxuK+9zSAyCPTuaqmZExrMueGb5ykGmNkaXS4/bTekBZQ//+bq+d
 oiQ8o0sJYHpVsUXo0/8dFOhJ6bTnS3fmxCQAILm6Mwl+onXoVEZqwItMmgwPUaMlN/17
 of8w==
X-Forwarded-Encrypted: i=1;
 AL+hErF5XjZKHQBZq3lBCu9NHyIvQ7WcrHOgBlLGkYPnqm0MUtSKVyvSrOttSjGB0ryJMKWv1VjfJ2VnrtXQyu5n@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHZz7hO1UTGLDFpQr0F/0GKpfRIvGdyuwhMFzBCUbh47ciB4/Nt
 ceEIDl+LPaR4FfPqsKqKfrhjxL82Hh5i+92PUukOqJ896bPiHawPnjvHQb3M0toW1NGPOAdzomf
 whXozETMeu8eR+Q0SIj60U2ms+1Cz9R7rhVVdVX4jm7obAi2sECw4NjzL0dlJQhMf25P9
X-Gm-Gg: AZFdTZeSeEhWygczJLfbcTaqv0KqLVclcNG94rsvcx0oipm2ix+nKPlLK33GdqnuN44
 9RFv5+q0Pk6IlI1HcKyzijF7DWeGekLiY9pelBMuIlkMJWLmDA9sI6NWESkoI2UzWnu8U2ZvPyh
 QJEbOUGXzyOmLoMzWH/VvhVEmPnioE/yCYIpQjI13EhPcRnU8Ks6tBKek/4ZwzIej/s9V7F/XqS
 Osf/XGzfewmN37P5X74H/io+2s0u3IvDTt3mljE9sGv4yK3D63YaXsFjUwfCYNB8K1tZEjsLVBG
 +ZPoBOBR5lAaomgjTcpvJhKG5kwjLyHwfEuHaG1NcTep1S9lBelBCe7ovjjQdj9L45kjVQvykWJ
 fIDJTdxD0OAIYEokjXEJGSeILplu+Lvv9xyocSrdlFaJ+qizUnLYQ6iCoM9fzT5c9vK4XEtgztm
 uq6CF3M4EO+b4u4Tb/nzh3mJO2+L5zMCwRijOQphMclHlZqOTJIN6YxF5UXl9GmSY1l3gs9rwxY
 dMeR+aCB2wO1keMIpmz/d//wrdWRCmAO1ShOofyXSggBGpD+eGaWt2Ozz6a+CetBeGyQGrsLxUM
 F+CJx6/X6vU/PnSzo2NnlWVXl0PE+Nc7L94+sK0mUA+lehPkU4I8FkYB84QhANCQiRyrJQIAyml
 w0UVJ1Nbp9ZLi/Re6K0FHgYowYZNQ8E4bOMG66Dc2LAuFI5MzP/RW5KhpXUK8EUB2oZerYNgm7D
 ycwwHMUHESEhlLFI2WVfhhdMTtrm/AP+UwM5Y/4sntEfYbRZA8cGiF96NdJ98=
X-Received: by 2002:a05:600d:1:b0:4bc:8888:bf01 with SMTP id
 5b1f17b1804b1-4bd936b249emr2872115e9.20.1797367914772; 
 Tue, 15 Dec 2026 12:51:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm827607f8f.40.2026.12.15.12.51.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:51:54 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:51:53 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 9c8b3afe3f37cb9f7195218033346dd0c65c1eb5
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 20:51:53 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3e9b815e8d5254b1f6838ea7b4b695acd2c536ec-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZVB-000000005t3-2Qei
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7547303491408988540=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7547303491408988540==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QFjMoqxpPQs="; charset=UTF-8

--QFjMoqxpPQs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Max =
Fillinger=2E

R=C4=83zvan Cojocaru has posted comments on this change by Ma=
x Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demai=
l )

Change subject: Check that remote-cert-ku is parsed correctly
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-=
Review+1

(5 comments)

Patchset:

PS3: 
Thanks! There's just a missing `go=
to err;` which is not strictly required since the `msg()` is currently fata=
l, but which makes error handling different from the rest of the function=
=2E

It's up to you if you want to touch that or not=2E


File src/openvpn/=
options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/d7b6b=
5ef_edc29a45?usp=3Demail :
PS1, Line 7401:             int ret =3D sscanf(p=
[j], "%x", &(options->remote_cert_ku[j - 1]));
> Since OpenSSL doesn't supp=
ort it, it seems best to me to not allow it in remote-cert-ku=2E [=E2=80=A6=
]
Acknowledged


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/ee=
3c9cd6_2e0f0a60?usp=3Demail :
PS1, Line 7404:             if (ret !=3D 1 ||=
 options->remote_cert_ku[j - 1] > 255)
> I added an error if the remote-cer=
t-ku is 0=2E [=E2=80=A6]
Acknowledged


https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2416/comment/e05dca9d_b3392e84?usp=3Demail :
PS1, Line 7404:       =
      if (ret !=3D 1 || options->remote_cert_ku[j - 1] > 255)
> Where is OP=
ENVPN_KU_MASK defined? I can't find it=2E
Sorry, mistyped=2E I meant `OPENV=
PN_KU_REQUIRED`=2E Doesn't matter at this point, since the argument for `> =
255` is good=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/3=
c14bda0_67f435a0?usp=3Demail :
PS1, Line 7406:                 msg(M_FATAL,=
 "Invalid remote-cert-ku: \"%s\"", p[j]);
> Done
This is still missing `got=
o err;` after the `msg()`=2E



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2416?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number:=
 2416
Gerrit-PatchSet: 3
Gerrit-Owner: Max Fillinger <max@max-fillinger=2En=
et>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revie=
wer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@max-fillin=
ger=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Da=
te: Tue, 15 Dec 2026 20:51:53 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labe=
ls: Yes
Comment-In-Reply-To: Max Fillinger <max@max-fillinger=2Enet>
Commen=
t-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--QFjMoqxpPQs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Max Fillinger=2E </p=
>
<p>R=C4=83zvan Cojocaru has posted comments on this change by Max Filling=
er=2E</p><p>Patch set 3:<span style=3D"border-radius: 3px; display: inline-=
block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review =
+1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?=
usp=3Demail">View Change</a></p><p>5 comments:</p><ul style=3D"list-style: =
none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2416?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:<=
/a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">Thanks! There&#39;s just a missing `goto err;` which is not strict=
ly required since the `msg()` is currently fatal, but which makes error han=
dling different from the rest of the function=2E</p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">It&#39;s up to you if =
you want to touch that or not=2E</p></li></ul></li><li style=3D"margin: 0; =
padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2416/comment/d7b6b5ef_edc29a45?usp=3Demail">Patch Set #1, Line 7401:</a> <=
code style=3D"font-family:monospace,monospace">            int ret =3D ssca=
nf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</code><=
/p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pad=
ding: 0 10px;">Since OpenSSL doesn&#39;t support it, it seems best to me to=
 not allow it in remote-cert-ku=2E [=E2=80=A6]</blockquote></p><p class=3D"=
blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Acknowledge=
d</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/co=
mment/ee3c9cd6_2e0f0a60?usp=3Demail">Patch Set #1, Line 7404:</a> <code sty=
le=3D"font-family:monospace,monospace">            if (ret !=3D 1 || option=
s-&gt;remote_cert_ku[j - 1] &gt; 255)</code></p><p><blockquote style=3D"bor=
der-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I added an erro=
r if the remote-cert-ku is 0=2E [=E2=80=A6]</blockquote></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Acknowledged</=
p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comme=
nt/e05dca9d_b3392e84?usp=3Demail">Patch Set #1, Line 7404:</a> <code style=
=3D"font-family:monospace,monospace">            if (ret !=3D 1 || options-=
&gt;remote_cert_ku[j - 1] &gt; 255)</code></p><p><blockquote style=3D"borde=
r-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Where is OPENVPN_=
KU_MASK defined? I can&#39;t find it=2E</blockquote></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">Sorry, mistyped=2E=
 I meant `OPENVPN_KU_REQUIRED`=2E Doesn&#39;t matter at this point, since t=
he argument for `&gt; 255` is good=2E</p></li><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/3c14bda0_67f435a0?usp=3Demail">Pa=
tch Set #1, Line 7406:</a> <code style=3D"font-family:monospace,monospace">=
                msg(M_FATAL, &quot;Invalid remote-cert-ku: \&quot;%s\&quot;=
&quot;, p[j]);</code></p><p><blockquote style=3D"border-left: 1px solid #aa=
a; margin: 10px 0; padding: 0 10px;">Done</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">This is still mi=
ssing `goto err;` after the `msg()`=2E</p></li></ul></li></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail=
">change 2416</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
416?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2416 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Max F=
illinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@li=
chtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Max Fillin=
ger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: T=
ue, 15 Dec 2026 20:51:53 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes =
</div>
<div style=3D"display:none"> Comment-In-Reply-To: Max Fillinger &lt;=
max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Comment-In-=
Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body=
></html>
--QFjMoqxpPQs=--


--===============7547303491408988540==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7547303491408988540==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7547303491408988540==--

