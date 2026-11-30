Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A200F606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kwX4NM4R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FiBx06ob;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=N7KsWDVG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=anITk5/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HOhV16wFNsXmOLM2fYGQS8iFvCLxagb14ZbLuEoJEG0=; b=kwX4NM4R1UWflKI/tf7mvwJgeJ
	W++EqNJlDsa0uVSpW391BIjnSRv5l6+sNWr3mLFuuFeqhdUZk+8I5f366E5ORbIUkbR7ZFyrM7Ht5
	giLY3uc2LPeUZDQmclIGJyIuI+ZBOt7nR7DXb2Unw3IEHGP+buxO/eT6SbYIEg80YgnE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9TK-000000000fj-1ld1;
	Mon, 30 Nov 2026 22:03:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY9TI-000000000fc-2APA
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:03:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6P1LFMwL+t6vlbff9RddronxnwoNnEiMFR37IY9g8Eo=; b=FiBx06obUlGP+5JbXNJjmdZPGf
 IAm6Jqr7sp2oxGcPgy23Ph/s7HGiNkIj3YZypoGMUef1ZYLSKI9cTPb5FARuRRT91cnaLDIBfCxK4
 U3OxoUZ03ynEtOvpxxHx91V9rNvo4yXvN6lgJQyF+y47C/SvejHk1Nf4P5niNfgLnzqw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6P1LFMwL+t6vlbff9RddronxnwoNnEiMFR37IY9g8Eo=; b=N7KsWDVGB+yo3J49RtcZzpUFq2
 lQoTGrOIo9BpFI07n7B/H5Oh/1zuTIbFQ6rajzOMYAkg2w5rv/FKwDsJUtJuQ8AslK7CewoQV6jkJ
 ZnOpVnVK28vbd16fjlwmlZZf/XRragKK9Md6u5EiBbqFTcWVbEVvbEDYJrszaxD4qYZM=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY9TG-0000000048X-0mC4 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:03:40 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so99791475e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 14:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796076211; x=1796681011; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6P1LFMwL+t6vlbff9RddronxnwoNnEiMFR37IY9g8Eo=;
 b=anITk5/20mmUmACPN4XIPGo6VNsQS/i4XImYqtoG1SlKR2LtmADwv5rHltNi2kLoIw
 OBnRQzphnrFeJmK/pQrWjqy+LRCOZlZLpYCJuYLIiYQ7KZoOf48gjXHnaMPWjEfgQFck
 u4IycJ0PZu9XZUZfVT2ZuKcHfKstlnvxpMQplZrUMu396OlemZTVhRwij0/DqmEubovi
 GY0OA5/plSpvFW0IfcuuYSVgzKiGGWKMHui/x+v6VfshEW7uScyffFJoWslo2Oyp8uiE
 cesdBA0YICDtzqEeVPFPxdNpg0P4TruZgs3xXRpPxsGtxuu+Qp8YGAhk0kpQiggtvwhv
 xGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076211; x=1796681011;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6P1LFMwL+t6vlbff9RddronxnwoNnEiMFR37IY9g8Eo=;
 b=jvd4l4OiW4iPuAf673fCJGWDepy5/ZjPpRdMUUTDQYvmwc7Rz0fUvmMZ2NPJ5/G/jv
 VT1E47UqNYXYW8Sw07Krf48oKkr5pRGYSqMpOlcW0jNm66HV5OUG2VtJ7P+KXToKymvX
 OBtBeRxm9HNjXO3vh4YYedIcWybSCTUsCW27eke6TRwC4JWY084o1MVVNlo+ldhtWwFD
 czp1k9rB5fhoTfCMocAGj58nl6rptlnp1RB2IxcpmFCGTuUFVWk/9kUBGfwkE40jJHNj
 Lc6ngEjlzmb/7GXsJQFLerHzU+A+1hls3sxkPNX96g3cdaa14EsP2Fzdkricltpo5Svn
 jGuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEH2HVV17QVHRLUkShjlIFT1uuNA0kfiBEn/K2Ztwg1PW0PCxc9ErfggHaNQLkvpc53c/lUZdI1rn2CnVkQ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8paCl1g97ZeEWe9ryRFkwOFIF8NQB/EEHSEsvKIMzbkfwRdquH
 j+ZuNiMdY3DT1YE0On05S9Q5lFQUSc6PDD7ReH6DYBXOPlDm98PTXySVEr/xjRFqNP6vubfFW1m
 ACs8anm4ad/g+ube9QZvpV410fhQkXM+5SuaRSHO2UKlnBGjI671pVOrxutLtaBAq0sSz
X-Gm-Gg: AZFdTZcGAo1eQByNHLEJNC3W+jlf0p021rB/wqZKR4mzFcSb3TakfYBBlyEFIqlsN2x
 y5KCy+CwYiu6fjlUj+jUEORiVadkrgpNNC3lYXHklyKXrHLMQaEdk5w9TzhwpEpSSL+7Rh1mktQ
 nZzDKaNZ1/FE+BE1VAFdO6wWbadx/5/4Bc4LgCjkbwtBfWlH5LkZEFzi3Ewmo+kqxuaTf77j4gO
 Ha05rura7JSEat4w5Y1q/Sho3RKx6oFgJo75BuJSEbmsdBECktYE4dPcSGuynWuwFmBjKjoOeQw
 DvzHIy1hbGkN4Vwvz4ZpFMB9aPJGzGSggYPObWuz+EyCEtEMQsbmApZ7VgSW4ADo7IhLCsEB6z1
 sv824DkhSb16apV0KFzmidevhx8FN9bYN7+XK1ryVItgPEzMy/tuVJpgW3nUXfkZ9pI1oaDY+cg
 X961sluvKjYzHidlF2kkk6i5y6J8XsLCzbu+cWaheRGYLyBeLe0IHGgpuwbUfBhLGZeI11WulqG
 jo8n5Ku6kEZCbXlmMXtM/4tnS6opCDfDHR0U2lpIvSCJalkJlbdgg5clsGt16VY9gZuTfQBl1UG
 7VohXXugt8fuCJ1YbsnaxBaZ4DRE13P7MwiD8/X/cEqBsvJZX2qtqUBaECn+y2bZ+d4lAS38/ob
 L1AN1Ip7btNK9PVjvCqWiJ5igPlVMBa8QLhw0r9su3z4Ml9PEYszYs2pJEcDqeqszc3w4eljpet
 +rnrkgJz5ZOtKjbuQyfW0WjPgBiwSaqHLdf29A1g==
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id
 5b1f17b1804b1-4bb88817d91mr728520385e9.23.1796076211408; 
 Mon, 30 Nov 2026 14:03:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853c9170sm1016849495e9.14.2026.11.30.14.03.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:03:31 -0800 (PST)
X-Google-Original-From: "buildbot (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 22:03:30 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: combinedCheckStateUpdate
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
X-Gerrit-Change-Number: 2382
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2382?usp=email>
X-Gerrit-Commit: e530205086e4926692463998f9cc2bdfc475048c
In-Reply-To: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
References: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDcxODc3MDAwLklkNDRhYzU4ODFmNTcwODhhZTc1YWE0MGRjZmM3MmFiYTBkYzk0ZjRlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb0ee73c34cc65ec0e1596db04f968236cd1fd0d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY9TG-0000000048X-0mC4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: split
 out the letter and digit check
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "buildbot \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.darnobyt@openvpn.net, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 heiko@ist.eigentlich.net
Cc: "buildbot \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7551968433174646989=="
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MIME_HTML_MOSTLY,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
Message-ID: <20261130220330.zI3kdonqK5G0MMrFEdZFHYTSAS0SX-rP2GmsooUr4Co@z>

--===============7551968433174646989==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="k+QyuGBgbiY="; charset=UTF-8

--k+QyuGBgbiY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The combined check state has been updated to SUCCESSFUL for patch set 1 of =
this change ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail )=
=2E

All checks:
Successful: Code Format Check, alpine-factory--disable-lz4=
, alpine-factory--disable-lzo, alpine-factory--disable-lzo--disable-lz4--en=
able-comp-stub, alpine-factory--disable-lzo--disable-management, alpine-fac=
tory--disable-management, alpine-factory--enable-developer-debug, alpine-fa=
ctory--enable-small, alpine-factory-mbedtls4, alpine-factory-openssl, arch-=
factory--disable-lz4, arch-factory--disable-lzo, arch-factory--disable-lzo-=
-disable-lz4--enable-comp-stub, arch-factory--disable-lzo--disable-manageme=
nt, arch-factory--disable-management, arch-factory--enable-developer-debug,=
 arch-factory--enable-small, arch-factory-mbedtls4, arch-factory-openssl, c=
ron2-fbsd14-factory--disable-lz4, cron2-fbsd14-factory--disable-lzo, cron2-=
fbsd14-factory--disable-lzo--disable-lz4--enable-comp-stub, cron2-fbsd14-fa=
ctory--disable-lzo--disable-management, cron2-fbsd14-factory--disable-manag=
ement, cron2-fbsd14-factory--enable-developer-debug, cron2-fbsd14-factory--=
enable-small, cron2-fbsd14-factory-openssl, cron2-fbsd15-factory--disable-l=
z4, cron2-fbsd15-factory--disable-lzo, cron2-fbsd15-factory--disable-lzo--d=
isable-lz4--enable-comp-stub, cron2-fbsd15-factory--disable-lzo--disable-ma=
nagement, cron2-fbsd15-factory--disable-management, cron2-fbsd15-factory--e=
nable-developer-debug, cron2-fbsd15-factory--enable-small, cron2-fbsd15-fac=
tory-openssl, cron2-fbsd15-smoketest, cron2-nbsd10-factory--disable-lz4, cr=
on2-nbsd10-factory--disable-lzo, cron2-nbsd10-factory--disable-lzo--disable=
-lz4--enable-comp-stub, cron2-nbsd10-factory--disable-lzo--disable-manageme=
nt, cron2-nbsd10-factory--disable-management, cron2-nbsd10-factory--enable-=
developer-debug, cron2-nbsd10-factory--enable-small, cron2-nbsd10-factory-m=
bedtls4, cron2-nbsd10-factory-openssl, cron2-obsd-factory--disable-lz4, cro=
n2-obsd-factory--disable-lzo, cron2-obsd-factory--disable-lzo--disable-lz4-=
-enable-comp-stub, cron2-obsd-factory--disable-lzo--disable-management, cro=
n2-obsd-factory--disable-management, cron2-obsd-factory--enable-developer-d=
ebug, cron2-obsd-factory--enable-small, cron2-obsd-factory-mbedtls4, cron2-=
obsd-factory-openssl, cron2-obsd75-factory--disable-lz4, cron2-obsd75-facto=
ry--disable-lzo, cron2-obsd75-factory--disable-lzo--disable-lz4--enable-com=
p-stub, cron2-obsd75-factory--disable-lzo--disable-management, cron2-obsd75=
-factory--disable-management, cron2-obsd75-factory--enable-developer-debug,=
 cron2-obsd75-factory--enable-small, cron2-obsd75-factory-openssl, cron2-oi=
2024-factory--disable-lz4, cron2-oi2024-factory--disable-lzo, cron2-oi2024-=
factory--disable-lzo--disable-lz4--enable-comp-stub, cron2-oi2024-factory--=
disable-lzo--disable-management, cron2-oi2024-factory--disable-management, =
cron2-oi2024-factory--enable-developer-debug, cron2-oi2024-factory--enable-=
small, cron2-oi2024-factory-openssl, debian-12-factory--disable-lz4, debian=
-12-factory--disable-lzo, debian-12-factory--disable-lzo--disable-lz4--enab=
le-comp-stub, debian-12-factory--disable-lzo--disable-management, debian-12=
-factory--disable-management, debian-12-factory--enable-developer-debug, de=
bian-12-factory--enable-small, debian-12-factory-openssl, debian-12-factory=
-package, debian-12-openvpn-legacy-factory-openssl, debian-13-factory--disa=
ble-lz4, debian-13-factory--disable-lzo, debian-13-factory--disable-lzo--di=
sable-lz4--enable-comp-stub, debian-13-factory--disable-lzo--disable-manage=
ment, debian-13-factory--disable-management, debian-13-factory--enable-deve=
loper-debug, debian-13-factory--enable-small, debian-13-factory-openssl, de=
bian-13-factory-package, debian-13-static-factory-openssl, debian-unstable-=
cppcheck, debian-unstable-factory--disable-lz4, debian-unstable-factory--di=
sable-lzo, debian-unstable-factory--disable-lzo--disable-lz4--enable-comp-s=
tub, debian-unstable-factory--disable-lzo--disable-management, debian-unsta=
ble-factory--disable-management, debian-unstable-factory--enable-developer-=
debug, debian-unstable-factory--enable-small, debian-unstable-factory-opens=
sl, debian-unstable-factory-package, fedora-45-arm64-factory--disable-lz4, =
fedora-45-arm64-factory--disable-lzo, fedora-45-arm64-factory--disable-lzo-=
-disable-lz4--enable-comp-stub, fedora-45-arm64-factory--disable-lzo--disab=
le-management, fedora-45-arm64-factory--disable-management, fedora-45-arm64=
-factory--enable-developer-debug, fedora-45-arm64-factory--enable-small, fe=
dora-45-arm64-factory-openssl, fedora-45-factory--disable-lz4, fedora-45-fa=
ctory--disable-lzo, fedora-45-factory--disable-lzo--disable-lz4--enable-com=
p-stub, fedora-45-factory--disable-lzo--disable-management, fedora-45-facto=
ry--disable-management, fedora-45-factory--enable-developer-debug, fedora-4=
5-factory--enable-small, fedora-45-factory-openssl, macos-m1-cmake, macos-m=
1-factory--disable-lz4, macos-m1-factory--disable-lzo, macos-m1-factory--di=
sable-lzo--disable-lz4--enable-comp-stub, macos-m1-factory--disable-lzo--di=
sable-management, macos-m1-factory--disable-management, macos-m1-factory--e=
nable-developer-debug, macos-m1-factory--enable-small, macos-m1-factory-mbe=
dtls4, macos-m1-factory-openssl, opensuse-leap-16-factory--disable-lz4, ope=
nsuse-leap-16-factory--disable-lzo, opensuse-leap-16-factory--disable-lzo--=
disable-lz4--enable-comp-stub, opensuse-leap-16-factory--disable-lzo--disab=
le-management, opensuse-leap-16-factory--disable-management, opensuse-leap-=
16-factory--enable-developer-debug, opensuse-leap-16-factory--enable-small,=
 opensuse-leap-16-factory-openssl, t-server-factory-tserver, ubuntu-2204-fa=
ctory--disable-lz4, ubuntu-2204-factory--disable-lzo, ubuntu-2204-factory--=
disable-lzo--disable-lz4--enable-comp-stub, ubuntu-2204-factory--disable-lz=
o--disable-management, ubuntu-2204-factory--disable-management, ubuntu-2204=
-factory--enable-developer-debug, ubuntu-2204-factory--enable-small, ubuntu=
-2204-factory-openssl, ubuntu-2204-factory-package, ubuntu-2404-android, ub=
untu-2404-arm64-factory--disable-lz4, ubuntu-2404-arm64-factory--disable-lz=
o, ubuntu-2404-arm64-factory--disable-lzo--disable-lz4--enable-comp-stub, u=
buntu-2404-arm64-factory--disable-lzo--disable-management, ubuntu-2404-arm6=
4-factory--disable-management, ubuntu-2404-arm64-factory--enable-developer-=
debug, ubuntu-2404-arm64-factory--enable-small, ubuntu-2404-arm64-factory-o=
penssl, ubuntu-2404-arm64-factory-package, ubuntu-2404-cmake, ubuntu-2404-d=
oxygen, ubuntu-2404-factory--disable-lz4, ubuntu-2404-factory--disable-lzo,=
 ubuntu-2404-factory--disable-lzo--disable-lz4--enable-comp-stub, ubuntu-24=
04-factory--disable-lzo--disable-management, ubuntu-2404-factory--disable-m=
anagement, ubuntu-2404-factory--enable-developer-debug, ubuntu-2404-factory=
--enable-small, ubuntu-2404-factory-openssl, ubuntu-2404-factory-package, u=
buntu-2404-mingw, ubuntu-2404-smoketest, ubuntu-2404-static-factory-openssl=
, ubuntu-2604-clang-factory--disable-lz4, ubuntu-2604-clang-factory--disabl=
e-lzo, ubuntu-2604-clang-factory--disable-lzo--disable-lz4--enable-comp-stu=
b, ubuntu-2604-clang-factory--disable-lzo--disable-management, ubuntu-2604-=
clang-factory--disable-management, ubuntu-2604-clang-factory--enable-develo=
per-debug, ubuntu-2604-clang-factory--enable-small, ubuntu-2604-clang-facto=
ry-openssl, ubuntu-2604-cmake, ubuntu-2604-factory--disable-lz4, ubuntu-260=
4-factory--disable-lzo, ubuntu-2604-factory--disable-lzo--disable-lz4--enab=
le-comp-stub, ubuntu-2604-factory--disable-lzo--disable-management, ubuntu-=
2604-factory--disable-management, ubuntu-2604-factory--enable-developer-deb=
ug, ubuntu-2604-factory--enable-small, ubuntu-2604-factory-openssl, ubuntu-=
2604-factory-package, ubuntu-2610-cmake, ubuntu-2610-factory--disable-lz4, =
ubuntu-2610-factory--disable-lzo, ubuntu-2610-factory--disable-lzo--disable=
-lz4--enable-comp-stub, ubuntu-2610-factory--disable-lzo--disable-managemen=
t, ubuntu-2610-factory--disable-management, ubuntu-2610-factory--enable-dev=
eloper-debug, ubuntu-2610-factory--enable-small, ubuntu-2610-factory-openss=
l, ubuntu-2610-factory-package, windows-server-2025-latent-ec2-msbuild-amd6=
4, windows-server-2025-latent-ec2-msbuild-amd64-clang, windows-server-2025-=
latent-ec2-msbuild-arm64, windows-server-2025-latent-ec2-msbuild-x86, windo=
ws-server-2025-latent-ec2-msbuild-x86-clang

Change subject: domain_helper:=
 split out the letter and digit check
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2382?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: combinedCheckStateUpdate
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
Gerrit-Chan=
ge-Number: 2382
Gerrit-PatchSet: 1
Gerrit-Owner: Heiko Hund <heiko@ist=2Eei=
gentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--k+QyuGBgbiY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>The combined chec=
k state has been updated to <strong>SUCCESSFUL</strong> for patch set 1 of =
this <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail=
">change</a>=2E</p><p><u><strong>All checks:</strong></u><br><strong>Succes=
sful:</strong> <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:=
8010/#/builders/1/builds/6171">Code Format Check</a>, <a href=3D"http://bui=
ldbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/188/builds/6369">alp=
ine-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/226/builds/6304">alpine-factory--disable-lz=
o</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/b=
uilders/183/builds/6282">alpine-factory--disable-lzo--disable-lz4--enable-c=
omp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8=
010/#/builders/178/builds/6258">alpine-factory--disable-lzo--disable-manage=
ment</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/=
#/builders/238/builds/6239">alpine-factory--disable-management</a>, <a href=
=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/679/bu=
ilds/479">alpine-factory--enable-developer-debug</a>, <a href=3D"http://bui=
ldbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/136/builds/6221">alp=
ine-factory--enable-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/786/builds/137">alpine-factory-mbedtls4</a>=
, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builde=
rs/763/builds/131">alpine-factory-openssl</a>, <a href=3D"http://buildbot=
=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/141/builds/6342">arch-fac=
tory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenv=
pn=2Ein:8010/#/builders/164/builds/6279">arch-factory--disable-lzo</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/38=
/builds/6263">arch-factory--disable-lzo--disable-lz4--enable-comp-stub</a>,=
 <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builder=
s/112/builds/6235">arch-factory--disable-lzo--disable-management</a>, <a hr=
ef=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/84/b=
uilds/6217">arch-factory--disable-management</a>, <a href=3D"http://buildbo=
t=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/665/builds/478">arch-fac=
tory--enable-developer-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2E=
aws=2Eopenvpn=2Ein:8010/#/builders/13/builds/6207">arch-factory--enable-sma=
ll</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/=
builders/801/builds/134">arch-factory-mbedtls4</a>, <a href=3D"http://build=
bot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/790/builds/130">arch-f=
actory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/275/builds/6083">cron2-fbsd14-factory--disable-lz4</a=
>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/build=
ers/270/builds/6032">cron2-fbsd14-factory--disable-lzo</a>, <a href=3D"http=
://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/277/builds/599=
7">cron2-fbsd14-factory--disable-lzo--disable-lz4--enable-comp-stub</a>, <a=
 href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/2=
73/builds/5988">cron2-fbsd14-factory--disable-lzo--disable-management</a>, =
<a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders=
/278/builds/5963">cron2-fbsd14-factory--disable-management</a>, <a href=3D"=
http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/678/builds=
/459">cron2-fbsd14-factory--enable-developer-debug</a>, <a href=3D"http://b=
uildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/272/builds/5939">c=
ron2-fbsd14-factory--enable-small</a>, <a href=3D"http://buildbot=2Ecommuni=
ty=2Eaws=2Eopenvpn=2Ein:8010/#/builders/783/builds/142">cron2-fbsd14-factor=
y-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:=
8010/#/builders/610/builds/1575">cron2-fbsd15-factory--disable-lz4</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/60=
6/builds/1560">cron2-fbsd15-factory--disable-lzo</a>, <a href=3D"http://bui=
ldbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/614/builds/1552">cro=
n2-fbsd15-factory--disable-lzo--disable-lz4--enable-comp-stub</a>, <a href=
=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/615/bu=
ilds/1546">cron2-fbsd15-factory--disable-lzo--disable-management</a>, <a hr=
ef=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/611/=
builds/1539">cron2-fbsd15-factory--disable-management</a>, <a href=3D"http:=
//buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/677/builds/441"=
>cron2-fbsd15-factory--enable-developer-debug</a>, <a href=3D"http://buildb=
ot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/613/builds/1531">cron2-=
fbsd15-factory--enable-small</a>, <a href=3D"http://buildbot=2Ecommunity=2E=
aws=2Eopenvpn=2Ein:8010/#/builders/751/builds/142">cron2-fbsd15-factory-ope=
nssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/=
#/builders/612/builds/1751">cron2-fbsd15-smoketest</a>, <a href=3D"http://b=
uildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/524/builds/3360">c=
ron2-nbsd10-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunit=
y=2Eaws=2Eopenvpn=2Ein:8010/#/builders/518/builds/3346">cron2-nbsd10-factor=
y--disable-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/526/builds/3329">cron2-nbsd10-factory--disable-lzo--d=
isable-lz4--enable-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2E=
aws=2Eopenvpn=2Ein:8010/#/builders/520/builds/3312">cron2-nbsd10-factory--d=
isable-lzo--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/519/builds/3293">cron2-nbsd10-factory=
--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eop=
envpn=2Ein:8010/#/builders/668/builds/451">cron2-nbsd10-factory--enable-dev=
eloper-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2E=
in:8010/#/builders/523/builds/3279">cron2-nbsd10-factory--enable-small</a>,=
 <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builder=
s/782/builds/128">cron2-nbsd10-factory-mbedtls4</a>, <a href=3D"http://buil=
dbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/799/builds/124">cron2=
-nbsd10-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/636/builds/800">cron2-obsd-factory--disable=
-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/=
#/builders/635/builds/792">cron2-obsd-factory--disable-lzo</a>, <a href=3D"=
http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/640/builds=
/788">cron2-obsd-factory--disable-lzo--disable-lz4--enable-comp-stub</a>, <=
a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/=
634/builds/781">cron2-obsd-factory--disable-lzo--disable-management</a>, <a=
 href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/6=
39/builds/775">cron2-obsd-factory--disable-management</a>, <a href=3D"http:=
//buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/676/builds/447"=
>cron2-obsd-factory--enable-developer-debug</a>, <a href=3D"http://buildbot=
=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/633/builds/762">cron2-obs=
d-factory--enable-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/779/builds/126">cron2-obsd-factory-mbedtls4=
</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/bu=
ilders/752/builds/120">cron2-obsd-factory-openssl</a>, <a href=3D"http://bu=
ildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/285/builds/6004">cr=
on2-obsd75-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/279/builds/5957">cron2-obsd75-factory=
--disable-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/284/builds/5922">cron2-obsd75-factory--disable-lzo--d=
isable-lz4--enable-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2E=
aws=2Eopenvpn=2Ein:8010/#/builders/287/builds/5890">cron2-obsd75-factory--d=
isable-lzo--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/283/builds/5839">cron2-obsd75-factory=
--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eop=
envpn=2Ein:8010/#/builders/661/builds/448">cron2-obsd75-factory--enable-dev=
eloper-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2E=
in:8010/#/builders/282/builds/5798">cron2-obsd75-factory--enable-small</a>,=
 <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builder=
s/787/builds/136">cron2-obsd75-factory-openssl</a>, <a href=3D"http://build=
bot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/293/builds/6028">cron2=
-oi2024-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2E=
aws=2Eopenvpn=2Ein:8010/#/builders/292/builds/5969">cron2-oi2024-factory--d=
isable-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein=
:8010/#/builders/291/builds/5944">cron2-oi2024-factory--disable-lzo--disabl=
e-lz4--enable-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/289/builds/5920">cron2-oi2024-factory--disa=
ble-lzo--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Ea=
ws=2Eopenvpn=2Ein:8010/#/builders/290/builds/5883">cron2-oi2024-factory--di=
sable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvp=
n=2Ein:8010/#/builders/667/builds/450">cron2-oi2024-factory--enable-develop=
er-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8=
010/#/builders/296/builds/5846">cron2-oi2024-factory--enable-small</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/77=
2/builds/137">cron2-oi2024-factory-openssl</a>, <a href=3D"http://buildbot=
=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/242/builds/6330">debian-1=
2-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2E=
openvpn=2Ein:8010/#/builders/54/builds/6269">debian-12-factory--disable-lzo=
</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/bu=
ilders/196/builds/6236">debian-12-factory--disable-lzo--disable-lz4--enable=
-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein=
:8010/#/builders/55/builds/6212">debian-12-factory--disable-lzo--disable-ma=
nagement</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8=
010/#/builders/163/builds/6203">debian-12-factory--disable-management</a>, =
<a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders=
/662/builds/467">debian-12-factory--enable-developer-debug</a>, <a href=3D"=
http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/4/builds/6=
203">debian-12-factory--enable-small</a>, <a href=3D"http://buildbot=2Ecomm=
unity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/794/builds/144">debian-12-factor=
y-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:=
8010/#/builders/63/builds/6159">debian-12-factory-package</a>, <a href=3D"h=
ttp://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/760/builds/=
144">debian-12-openvpn-legacy-factory-openssl</a>, <a href=3D"http://buildb=
ot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/438/builds/4298">debian=
-13-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/436/builds/4236">debian-13-factory--disable=
-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/=
#/builders/441/builds/4212">debian-13-factory--disable-lzo--disable-lz4--en=
able-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/440/builds/4194">debian-13-factory--disable-lzo--disa=
ble-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/437/builds/4180">debian-13-factory--disable-managemen=
t</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/b=
uilders/681/builds/465">debian-13-factory--enable-developer-debug</a>, <a h=
ref=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/435=
/builds/4173">debian-13-factory--enable-small</a>, <a href=3D"http://buildb=
ot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/756/builds/140">debian-=
13-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopen=
vpn=2Ein:8010/#/builders/445/builds/4152">debian-13-factory-package</a>, <a=
 href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/7=
44/builds/142">debian-13-static-factory-openssl</a>, <a href=3D"http://buil=
dbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/630/builds/858">debia=
n-unstable-cppcheck</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eope=
nvpn=2Ein:8010/#/builders/28/builds/6294">debian-unstable-factory--disable-=
lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#=
/builders/104/builds/6234">debian-unstable-factory--disable-lzo</a>, <a hre=
f=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/80/bu=
ilds/6194">debian-unstable-factory--disable-lzo--disable-lz4--enable-comp-s=
tub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#=
/builders/36/builds/6176">debian-unstable-factory--disable-lzo--disable-man=
agement</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:80=
10/#/builders/75/builds/6155">debian-unstable-factory--disable-management</=
a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/buil=
ders/666/builds/446">debian-unstable-factory--enable-developer-debug</a>, <=
a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/=
76/builds/6134">debian-unstable-factory--enable-small</a>, <a href=3D"http:=
//buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/771/builds/140"=
>debian-unstable-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommunit=
y=2Eaws=2Eopenvpn=2Ein:8010/#/builders/37/builds/6114">debian-unstable-fact=
ory-package</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ei=
n:8010/#/builders/669/builds/489">fedora-45-arm64-factory--disable-lz4</a>,=
 <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builder=
s/673/builds/485">fedora-45-arm64-factory--disable-lzo</a>, <a href=3D"http=
://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/659/builds/480=
">fedora-45-arm64-factory--disable-lzo--disable-lz4--enable-comp-stub</a>, =
<a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders=
/654/builds/477">fedora-45-arm64-factory--disable-lzo--disable-management</=
a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/buil=
ders/675/builds/468">fedora-45-arm64-factory--disable-management</a>, <a hr=
ef=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/664/=
builds/418">fedora-45-arm64-factory--enable-developer-debug</a>, <a href=3D=
"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/652/build=
s/455">fedora-45-arm64-factory--enable-small</a>, <a href=3D"http://buildbo=
t=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/750/builds/138">fedora-4=
5-arm64-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/648/builds/557">fedora-45-factory--disable-=
lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#=
/builders/644/builds/552">fedora-45-factory--disable-lzo</a>, <a href=3D"ht=
tp://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/651/builds/5=
47">fedora-45-factory--disable-lzo--disable-lz4--enable-comp-stub</a>, <a h=
ref=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/641=
/builds/542">fedora-45-factory--disable-lzo--disable-management</a>, <a hre=
f=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/650/b=
uilds/539">fedora-45-factory--disable-management</a>, <a href=3D"http://bui=
ldbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/663/builds/474">fedo=
ra-45-factory--enable-developer-debug</a>, <a href=3D"http://buildbot=2Ecom=
munity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/643/builds/537">fedora-45-facto=
ry--enable-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvp=
n=2Ein:8010/#/builders/778/builds/139">fedora-45-factory-openssl</a>, <a hr=
ef=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/365/=
builds/5636">macos-m1-cmake</a>, <a href=3D"http://buildbot=2Ecommunity=2Ea=
ws=2Eopenvpn=2Ein:8010/#/builders/190/builds/6284">macos-m1-factory--disabl=
e-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010=
/#/builders/179/builds/6245">macos-m1-factory--disable-lzo</a>, <a href=3D"=
http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/90/builds/=
6219">macos-m1-factory--disable-lzo--disable-lz4--enable-comp-stub</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/6/=
builds/6222">macos-m1-factory--disable-lzo--disable-management</a>, <a href=
=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/160/bu=
ilds/6181">macos-m1-factory--disable-management</a>, <a href=3D"http://buil=
dbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/660/builds/454">macos=
-m1-factory--enable-developer-debug</a>, <a href=3D"http://buildbot=2Ecommu=
nity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/191/builds/6163">macos-m1-factory=
--enable-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/788/builds/136">macos-m1-factory-mbedtls4</a>, <a hre=
f=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/796/b=
uilds/130">macos-m1-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommu=
nity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/507/builds/3666">opensuse-leap-16=
-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eo=
penvpn=2Ein:8010/#/builders/496/builds/3626">opensuse-leap-16-factory--disa=
ble-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:80=
10/#/builders/514/builds/3607">opensuse-leap-16-factory--disable-lzo--disab=
le-lz4--enable-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/516/builds/3604">opensuse-leap-16-factory--=
disable-lzo--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/506/builds/3593">opensuse-leap-16-fac=
tory--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/671/builds/474">opensuse-leap-16-factory--e=
nable-developer-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eo=
penvpn=2Ein:8010/#/builders/501/builds/3586">opensuse-leap-16-factory--enab=
le-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8=
010/#/builders/759/builds/139">opensuse-leap-16-factory-openssl</a>, <a hre=
f=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/592/b=
uilds/2058">t-server-factory-tserver</a>, <a href=3D"http://buildbot=2Ecomm=
unity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/129/builds/6314">ubuntu-2204-fac=
tory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenv=
pn=2Ein:8010/#/builders/151/builds/6238">ubuntu-2204-factory--disable-lzo</=
a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/buil=
ders/130/builds/6208">ubuntu-2204-factory--disable-lzo--disable-lz4--enable=
-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein=
:8010/#/builders/230/builds/6191">ubuntu-2204-factory--disable-lzo--disable=
-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ei=
n:8010/#/builders/12/builds/6174">ubuntu-2204-factory--disable-management</=
a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/buil=
ders/653/builds/463">ubuntu-2204-factory--enable-developer-debug</a>, <a hr=
ef=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/194/=
builds/6150">ubuntu-2204-factory--enable-small</a>, <a href=3D"http://build=
bot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/785/builds/143">ubuntu=
-2204-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eo=
penvpn=2Ein:8010/#/builders/202/builds/6137">ubuntu-2204-factory-package</a=
>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/build=
ers/367/builds/4860">ubuntu-2404-android</a>, <a href=3D"http://buildbot=2E=
community=2Eaws=2Eopenvpn=2Ein:8010/#/builders/587/builds/2336">ubuntu-2404=
-arm64-factory--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Ea=
ws=2Eopenvpn=2Ein:8010/#/builders/565/builds/2311">ubuntu-2404-arm64-factor=
y--disable-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/568/builds/2293">ubuntu-2404-arm64-factory--disable-l=
zo--disable-lz4--enable-comp-stub</a>, <a href=3D"http://buildbot=2Ecommuni=
ty=2Eaws=2Eopenvpn=2Ein:8010/#/builders/570/builds/2288">ubuntu-2404-arm64-=
factory--disable-lzo--disable-management</a>, <a href=3D"http://buildbot=2E=
community=2Eaws=2Eopenvpn=2Ein:8010/#/builders/588/builds/2273">ubuntu-2404=
-arm64-factory--disable-management</a>, <a href=3D"http://buildbot=2Ecommun=
ity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/682/builds/413">ubuntu-2404-arm64-=
factory--enable-developer-debug</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/571/builds/2272">ubuntu-2404-arm64-fa=
ctory--enable-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eope=
nvpn=2Ein:8010/#/builders/802/builds/140">ubuntu-2404-arm64-factory-openssl=
</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/bu=
ilders/583/builds/2265">ubuntu-2404-arm64-factory-package</a>, <a href=3D"h=
ttp://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/364/builds/=
5525">ubuntu-2404-cmake</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/412/builds/4311">ubuntu-2404-doxygen</a>, <=
a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/=
253/builds/5956">ubuntu-2404-factory--disable-lz4</a>, <a href=3D"http://bu=
ildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/260/builds/5922">ub=
untu-2404-factory--disable-lzo</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/256/builds/5906">ubuntu-2404-factory-=
-disable-lzo--disable-lz4--enable-comp-stub</a>, <a href=3D"http://buildbot=
=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/258/builds/5900">ubuntu-2=
404-factory--disable-lzo--disable-management</a>, <a href=3D"http://buildbo=
t=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/268/builds/5880">ubuntu-=
2404-factory--disable-management</a>, <a href=3D"http://buildbot=2Ecommunit=
y=2Eaws=2Eopenvpn=2Ein:8010/#/builders/655/builds/446">ubuntu-2404-factory-=
-enable-developer-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=
=2Eopenvpn=2Ein:8010/#/builders/269/builds/5864">ubuntu-2404-factory--enabl=
e-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:80=
10/#/builders/774/builds/143">ubuntu-2404-factory-openssl</a>, <a href=3D"h=
ttp://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/254/builds/=
5844">ubuntu-2404-factory-package</a>, <a href=3D"http://buildbot=2Ecommuni=
ty=2Eaws=2Eopenvpn=2Ein:8010/#/builders/363/builds/5332">ubuntu-2404-mingw<=
/a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/bui=
lders/582/builds/2693">ubuntu-2404-smoketest</a>, <a href=3D"http://buildbo=
t=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/753/builds/143">ubuntu-2=
404-static-factory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaw=
s=2Eopenvpn=2Ein:8010/#/builders/605/builds/2008">ubuntu-2604-clang-factory=
--disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/604/builds/2000">ubuntu-2604-clang-factory--disable-l=
zo</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/=
builders/600/builds/1994">ubuntu-2604-clang-factory--disable-lzo--disable-l=
z4--enable-comp-stub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eop=
envpn=2Ein:8010/#/builders/598/builds/1990">ubuntu-2604-clang-factory--disa=
ble-lzo--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Ea=
ws=2Eopenvpn=2Ein:8010/#/builders/593/builds/1986">ubuntu-2604-clang-factor=
y--disable-management</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eo=
penvpn=2Ein:8010/#/builders/674/builds/475">ubuntu-2604-clang-factory--enab=
le-developer-debug</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopen=
vpn=2Ein:8010/#/builders/594/builds/1984">ubuntu-2604-clang-factory--enable=
-small</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:801=
0/#/builders/800/builds/138">ubuntu-2604-clang-factory-openssl</a>, <a href=
=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/551/bu=
ilds/2759">ubuntu-2604-cmake</a>, <a href=3D"http://buildbot=2Ecommunity=2E=
aws=2Eopenvpn=2Ein:8010/#/builders/548/builds/2714">ubuntu-2604-factory--di=
sable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:=
8010/#/builders/537/builds/2702">ubuntu-2604-factory--disable-lzo</a>, <a h=
ref=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/547=
/builds/2697">ubuntu-2604-factory--disable-lzo--disable-lz4--enable-comp-st=
ub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/=
builders/543/builds/2688">ubuntu-2604-factory--disable-lzo--disable-managem=
ent</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#=
/builders/542/builds/2682">ubuntu-2604-factory--disable-management</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/68=
0/builds/462">ubuntu-2604-factory--enable-developer-debug</a>, <a href=3D"h=
ttp://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/550/builds/=
2673">ubuntu-2604-factory--enable-small</a>, <a href=3D"http://buildbot=2Ec=
ommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/745/builds/139">ubuntu-2604-f=
actory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/538/builds/2648">ubuntu-2604-factory-package</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/63=
1/builds/973">ubuntu-2610-cmake</a>, <a href=3D"http://buildbot=2Ecommunity=
=2Eaws=2Eopenvpn=2Ein:8010/#/builders/624/builds/960">ubuntu-2610-factory--=
disable-lz4</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ei=
n:8010/#/builders/620/builds/952">ubuntu-2610-factory--disable-lzo</a>, <a =
href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/62=
1/builds/947">ubuntu-2610-factory--disable-lzo--disable-lz4--enable-comp-st=
ub</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/=
builders/618/builds/942">ubuntu-2610-factory--disable-lzo--disable-manageme=
nt</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/=
builders/629/builds/939">ubuntu-2610-factory--disable-management</a>, <a hr=
ef=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/657/=
builds/459">ubuntu-2610-factory--enable-developer-debug</a>, <a href=3D"htt=
p://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/622/builds/93=
8">ubuntu-2610-factory--enable-small</a>, <a href=3D"http://buildbot=2Ecomm=
unity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/748/builds/139">ubuntu-2610-fact=
ory-openssl</a>, <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ei=
n:8010/#/builders/628/builds/926">ubuntu-2610-factory-package</a>, <a href=
=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/398/bu=
ilds/4673">windows-server-2025-latent-ec2-msbuild-amd64</a>, <a href=3D"htt=
p://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/396/builds/43=
65">windows-server-2025-latent-ec2-msbuild-amd64-clang</a>, <a href=3D"http=
://buildbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/395/builds/446=
8">windows-server-2025-latent-ec2-msbuild-arm64</a>, <a href=3D"http://buil=
dbot=2Ecommunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/397/builds/4422">wind=
ows-server-2025-latent-ec2-msbuild-x86</a>, <a href=3D"http://buildbot=2Eco=
mmunity=2Eaws=2Eopenvpn=2Ein:8010/#/builders/399/builds/4242">windows-serve=
r-2025-latent-ec2-msbuild-x86-clang</a><br></p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail">View Change</a></p><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3De=
mail">change 2382</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2382?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: combinedCheckSta=
teUpdate </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2382 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>

</body></html>
--k+QyuGBgbiY=--


--===============7551968433174646989==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7551968433174646989==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7551968433174646989==--

