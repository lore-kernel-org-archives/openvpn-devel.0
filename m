Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0E1606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZR/LcpBr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Epx852Fr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gmEjpkam;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cHR06BIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6xwjVWcbcWPNS6RUolRuwPM/fcdDAteiuvdOJgX0PgY=; b=ZR/LcpBrF7i/Qg5TN3RdSLEDhN
	4sfdkgwhkfxg6ipJNV2Ev8Q3SFmmTekBBRh854Rew7DwP7TfVW+1kIxWNdepfi1VZDYKsEClbtDBv
	3R9Huc3dXaSwMF2urv87soE0zN0o8yUb0iOyZre1Ejfmjax//4zWMej5w2UbzZJ+//2Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiOgV-0000000016L-1gem;
	Tue, 29 Dec 2026 04:19:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiOgU-0000000016E-0Tl1
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 04:19:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e9P0mRFBVtifCc1Z+trYUOsdFwAtbPvbkLQ2RtlBmyA=; b=Epx852FrrHEoQjtLyAzfBxX9OO
 g9aSDGj9r32p2FrHG6RBe8zITKezv3xK7dOcNsGJDj5pxjOlJ1ikjjrLmTOEavY9xSwdaqW6pI56i
 6tR/mnS1u+sWqvGKZTfgmRwWRcB1JbIlPakZmFCi81AeKK6/RNDPJpKtQrlMoNSAZDzM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e9P0mRFBVtifCc1Z+trYUOsdFwAtbPvbkLQ2RtlBmyA=; b=gmEjpkam2zTbHfKIsuolBdRjzt
 bg8+Egp4yKB9KDi+cjqycbWZscdzVjyGbg4oR84yo2NOVH4WZbHU4WcdYpnxprlsAHFlzenOqbnoA
 nBdiCVS73jITCb1LgMcAPYXm4HQreNh5/AHAatUE+sq2VObSIuM59/MRwvLmWskxnkD8=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiOgS-000000004l7-2x6R for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 04:19:38 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso3194284f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 20:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798517970; x=1799122770; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=e9P0mRFBVtifCc1Z+trYUOsdFwAtbPvbkLQ2RtlBmyA=;
 b=cHR06BItp0AMnonaPT4j4gnxl0HZAbiBp9JTQRS8JwPLkadKFMt3nfpzLqaC8kVkDU
 QZn+c7U0rCSQs1VG/fSmuOFupQHo/c3OaURkeQnGEAiW7CbLxXGXNFWn4SOyPBZdcfwS
 aywJPB5CK6GcPSRYM3O7kl/RwaXvrHKopUPUGVqJGARKDP3zV86vXvoKXQrJ5DZt/t4T
 F5mBaCxQqdoNEZZranfdI/qG4TjKwY+eDnFl2xpoKisouK5QzjIHlCr/x6vtPWpv++bM
 nYLkgureHLIS54Xe9gw9Hiyv3efi/RaK2lE/mwEsYoOcxbejE45hgAmmNkTk3ETpJFA9
 +49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517970; x=1799122770;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e9P0mRFBVtifCc1Z+trYUOsdFwAtbPvbkLQ2RtlBmyA=;
 b=Ailh98EvFkv7iJpX501gyXuZoclcGKYChTMDpzaIddZBhqNuXGKSHc0d1HUyi04/v7
 p+0XnoYPSyv3SVpC/x8mDBeBancKdO/oFcHpJa6J7q75TTtk4/N0lBzmPF0ZXxY2nu8c
 zkrH+JYzs7Xk69/24HODIA7UzI9N2NNM5VEtLZuQelOofuQElWuYApeTQSxsyVvtXhKS
 UFCFAlH47b3cJ/MdL/MIvQOjTBf6fwwZNABN4Rod2Pq0NaJy4xHglUjCpp1V4+ypOSK2
 8OKMKIU+2+83kCf8MZt7qm/7ASpQ/A/S83udjofpJsU0VrWnpx57MuXp6PiLBudicKeM
 CWkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF2H5v/5lSV+QjXSQ1e4kgHCIQkkOQ6iW1rFb4SYRJNuWYPIzwfT61o3L2WHIRx8LqyVPAxblqYeNZD/hQ0@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFz975+GXhcDHsev8gTIjGQJJs1MC3YcueZSTf3v/9n+BGxGNSS
 C8V21UNLZh5CZw1XDmkB+yzV5ndLcpbjidW48cEM9Xv2uCgwux5c+zjnyloQzjV7/htZ1VRSuPN
 BYg4s5eLBPkB1iDHOAvXahUncfyQhvxtOB1jXzan981GHX5jbm6NDwy+Y6eFtYJleiqDWO0LHVL
 l4mLhN5g==
X-Gm-Gg: AZFdTZeuyIy8n0xQKfYzI7u9IDe2/fiWZS6/bIYbBiRJsUl1yIH4+SiXrEwHu0Z3nTI
 8U1VRUvQcgHnGmR2W8hZJKxsTqUpUOoOQzNJ/hR2muzBQR+sSCOGF4aiO75GdD4gfqyJBOCgtr9
 htbpFilfGxb2nmxqEfKlsYoOhZKR1nKlSzj+qOcMuZWGR94rIqb7OUGF3gpRN9Kb8dn9Petz1kt
 0BlZMQaztTf2ppusSWFQUOGfXws0zvlq4Sa9QqDXkQOo8YyU5YmBmkI1qnAaIOajsvPlfKP/vKx
 UL5clry6HwG3qDtkPT7rmw5iopt3dR61bT2YQmbPk5cHXZzVC0PsL9+x0mBksdMo3L5qDUF/L7G
 v0KMzRiz2LtP5IOwkh9pBRghkK9ug1wWLlAuLh3D3mSpAvH+X2/3a9YutkMkV8hn8nAhHiMbTqY
 ufFdvQKLHZdKFA1/1uZWKViZ4SiypCJ/kqxnv9XWVqUFeakbfPpONbq0+LYl7up/POqMymMl2UD
 fGPjs3dtnOBR2g6roMd1X5nik8DRa3JqXGB6X/STo0W7iu6SR7TkYy1yznqKNWN4Bc7ZhSeySvn
 r4AbBdoaDV+Ow04hNGD+rtHXQBElFRpBHEFalQWiJlhs5ETTm4K7DbLdTmmzX07/rZQfjhwrz4p
 n+D1/lu11gvq9XFxV/uLWQ/uMAUDY/6Kxd+RB8xQBsN56kePjjiWzWKhkiideM5PzeqOKgDIRVZ
 o4Nf9TyKKantZDvMizS7A+na/y92x4Fg2PPbceBg==
X-Received: by 2002:a05:6000:40c9:b0:4ef:ce28:37ed with SMTP id
 ffacd0b85a97d-4effe7bd6fcmr34010903f8f.27.1798517970002; 
 Mon, 28 Dec 2026 20:19:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm46650080f8f.48.2026.12.28.20.19.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 20:19:29 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 04:19:28 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I268c6b1221ec8835f807eb752c555936eac2a804
X-Gerrit-Change-Number: 2502
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2502?usp=email>
X-Gerrit-Commit: 2a5cbcb99f377ef2b32ebee2dd76383ba5217d25
X-Gerrit-Comment-Date: Tue, 29 Dec 2026 04:19:28 +0000
In-Reply-To: <gerrit.1798517389000.I268c6b1221ec8835f807eb752c555936eac2a804@gerrit.openvpn.net>
References: <gerrit.1798517389000.I268c6b1221ec8835f807eb752c555936eac2a804@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTE3Mzg5MDAwLkkyNjhjNmIxMjIxZWM4ODM1ZjgwN2ViNzUyYzU1NTkzNmVhYzJhODA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <60203668a858aa0edf32d1735e7e4ce1b16c8af0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiOgS-000000004l7-2x6R
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: lladdr: check the
 number of parsed MAC address octets on Linux
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Name of user not set \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: mike.heavenearth@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8037315208272135037=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8037315208272135037==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="AXUTRVRmqNM="; charset=UTF-8

--AXUTRVRmqNM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

mike=2Eheavenearth@g=
mail=2Ecom has posted comments on this change by mike=2Eheavenearth@gmail=
=2Ecom=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2502?usp=3Demail )

=
Change subject: lladdr: check the number of parsed MAC address octets on Li=
nux
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1:

(1 comment)

Patchset:

PS1: 
This series fixes --lladdr handling o=
n Linux=2E Following Gert's suggestion
on security@ (handled as a regular b=
ug, not a security issue), I am
submitting it here=2E

1/2 lladdr: set_llad=
dr_linux() ignored the sscanf() return value and could
    pass uninitializ=
ed bytes to net_addr_ll_set() on a short parse=2E
2/2 socket_util: mac_addr=
_safe() accepted missing/empty octets and extra
    separators; it now requ=
ires exactly six 1-2 digit hex octets separated
    by colons=2E Adds table=
-driven unit tests in test_socket=2Ec=2E

Testing on Linux on top of 9b6d2e=
12: each commit builds without new
warnings and passes all 21 unit test pro=
grams; t_lpback=2Esh and t_cltsrv=2Esh
pass (t_net=2Esh failed in my contai=
ner environment due to no dummy interface
support; t_server_null=2Esh and t=
_client=2Esh were skipped)=2E A separate
out-of-tree Linux backend mock als=
o passed under Valgrind and ASan/UBSan
with no errors=2E

The unit test is =
intended for master only=2E As release/2=2E7 predates the
lladdr=2Ec rewrit=
e in 1e918232e20, I am happy to prepare a separate backport
for 1/2 once th=
e master approach is agreed on =E2=80=94 please also let me know
whether 2/=
2 should go to release/2=2E7 at all=2E



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2502?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I268c6b1221ec8835f807eb752c555936eac2a804
Gerrit-Chan=
ge-Number: 2502
Gerrit-PatchSet: 1
Gerrit-Owner: mike=2Eheavenearth@gmail=
=2Ecom
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 29 Dec=
 2026 04:19:28 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--AXUTRVRmqNM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>mike=2Eheavenearth@gmail=2Eco=
m has posted comments on this change by mike=2Eheavenearth@gmail=2Ecom=2E</=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2502?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"li=
st-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;">=
<p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2502?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Thi=
s series fixes --lladdr handling on Linux=2E Following Gert&#39;s suggestio=
n<br>on security@ (handled as a regular bug, not a security issue), I am<br=
>submitting it here=2E</p><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">1/2 lladdr: set_lladdr_linux() igno=
red the sscanf() return value and could<br>    pass uninitialized bytes to =
net_addr_ll_set() on a short parse=2E<br>2/2 socket_util: mac_addr_safe() a=
ccepted missing/empty octets and extra<br>    separators; it now requires e=
xactly six 1-2 digit hex octets separated<br>    by colons=2E Adds table-dr=
iven unit tests in test_socket=2Ec=2E</pre><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">Testing on Linux on top of 9b6d=
2e12: each commit builds without new<br>warnings and passes all 21 unit tes=
t programs; t_lpback=2Esh and t_cltsrv=2Esh<br>pass (t_net=2Esh failed in m=
y container environment due to no dummy interface<br>support; t_server_null=
=2Esh and t_client=2Esh were skipped)=2E A separate<br>out-of-tree Linux ba=
ckend mock also passed under Valgrind and ASan/UBSan<br>with no errors=2E</=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">The unit test is intended for master only=2E As release/2=2E7 predates t=
he<br>lladdr=2Ec rewrite in 1e918232e20, I am happy to prepare a separate b=
ackport<br>for 1/2 once the master approach is agreed on =E2=80=94 please a=
lso let me know<br>whether 2/2 should go to release/2=2E7 at all=2E</p></li=
></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2502?usp=3Demail">change 2502</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2502?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I268c6b1221ec8835f807eb752c555936ea=
c2a804 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2502 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: mike=2Eheavenearth@gmail=2Ecom </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 29 Dec 2026 04:1=
9:28 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </di=
v>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html=
>
--AXUTRVRmqNM=--


--===============8037315208272135037==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8037315208272135037==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8037315208272135037==--

