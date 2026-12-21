Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A739606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZhxfwU9Q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dYF9uV2D;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FwFOePqk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Mv3dZ61w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wkvolCWlXIxN/Qu4YkgPg3y6Veqh2gsTyehBdy9htxs=; b=ZhxfwU9QMBtBYp/TXbdb5eMSoP
	+c4spjvqeqG1NbygmLBhmrqVF5ks9UrAO1JpOTVVkSaV2CuopZm38D8YbIMyqBqYsCir2A/OSo3de
	o/jrr3tuLxhx+FXMlNVF6DtOycJmmqQS3y/0f5hgHJfCWN1aumIUlfV56Hy1aSP+/dcQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfce6-000000006FK-3phb;
	Mon, 21 Dec 2026 12:37:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfce5-000000006FD-0b4m
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:37:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=thzIEf6OBpEnHXGwR0ywoXKgb964NEY4sA8dCVRuBL8=; b=dYF9uV2DqVuNVzJlJCDV7Asq1T
 1wBZ5naDL4EoW38VNKPeHRXUj3ur7fe5xHOggswTNYsA7UtnfzE6ikufe9je+W7JwXoiepP7ovMCS
 1JbgrB8RT2FIzt7/uT9lkIqu51JJN5egDQa1KXWLHV2PEIwTlbYAz5QeNryUpgbxYFus=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=thzIEf6OBpEnHXGwR0ywoXKgb964NEY4sA8dCVRuBL8=; b=FwFOePqkOZtFAhpZKZ9qYt9Ny+
 2yf6Db5aBL+58Js/vLWqDpSPboY43unjazgrbfIIK5K4fK84wRT1BdUyScdpmaNlWLn1/D96skqhc
 UVQPZM7l0Du43dvv8emPVrebpS1h5UIdTgnChRQro1pbpe93SpjXpKS6YAUpaIvFq71Y=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfce3-000000000yw-1Q3G for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:37:41 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so33304675e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797856653; x=1798461453; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=thzIEf6OBpEnHXGwR0ywoXKgb964NEY4sA8dCVRuBL8=;
 b=Mv3dZ61wkIIULYFPKTW6lazqVWR9kyBDZRmoKSHMS62pk2D9KSesy8fK+RgF1mAEM/
 UgxabJhaDCdybiSEbcNtHEOrtnpW5luLTwNTI5ywpaLLwX6dD8Bx6IYOHyJ0KKyQ0cvA
 S8FKweGCd9GHCI14uoY6VoGZT6Eql0LyVG4PsQesaD9vYzNdfW7lyHNcBEngoirV1j4O
 /W6czlPW+FktnLl06OEaJ7zFE81wNVtrSNXegrBUUfwmpBHl7QhimlPgn57C+7/DCysp
 K5zPQKufHGo6IpYDB5NtciX/88c9UjrYT84Xph664jTKkUdB4znAQbY112IeNJ6mjw8K
 AAVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797856653; x=1798461453;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=thzIEf6OBpEnHXGwR0ywoXKgb964NEY4sA8dCVRuBL8=;
 b=LFBK+xqHMn2iNubR8lvFZSM4I5ee7QnBEIgG71unpirIc91ESUUN+QeEE8uN6rFKou
 p4ifLXCHyKSRw5bLJjtNzO8jtcevqAGDtvNVH1sxKrNp7EDQKSHt5o/MTZ34d0GkBabW
 Le+mYyMxsfBoqzTtWCzGdNQCDvVlc/idr2LWj+PZSjbl4NztDppZLhLNElUxtvsOEMei
 ecKHulvcCuuccheaFLM4Py8Hz9gFEmYpGYZYuK6fJnmuwSq5Qqh3kKCCC0GxSK8yXrhr
 NqVY+RBaRyR4Z/JMxpGaPQyi/TTzN0Ay79TPy/Z6Eza6RQIVvsvvkYjUtFRNt/Pf96/A
 xTcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGfo9M3e4tHcIrcPFsvyAFyFTlrS1cC84jGJ9hKzs+X629wH4y3NAm4QYuTnpp5WJzEuh66QH0nqxWd4QG/@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHU97KYEinFboe0ckaTfX6zgS003rTyUk1e3CthxevcYYqhMduJ
 AffJX91+ah1H0HbMhp3SFx3F8T++eQWE36O+PQ99RYlpcDP9w0IxKIgvM4Y3J26+f0HxkzBSxa3
 IorNGQoVuxs1UHIaRsSDz+N/+67cWtdES4qn3ubn30jS34EAYD94PSTIqvZlR+7kkB+Pi
X-Gm-Gg: AZFdTZfTsvfzKg9u9W/N6VUIqoysoKWUlIZnGauBt/9mYjKhoga80KxXRr9XbK5ZGYL
 aCV9oKx62ch9wJxlx2gUGRmWrOwUIQU1keyco4SBEXGTfhHl6HEUAppYRvIQ0AGpzFdpQlW/R2+
 tfwHvBlfa0fEkD6FooNRk/6wPAaqQBJjT8lRXnDzkobpqTv4jkhvAiR61nYFbCnbMdvdRBGhUCc
 conjoqDdBiUCfKwyW81Y4SoW/rO7iCbSI4O0mBdV2ol1bW/Nq5EyAnMWJxDv8cE2YE9Z6OM4hF0
 Wvj+/2L83qzTRojMwOyX2wJg+FcjdCXuL1NurtxSr/Pd2zuGcx6uH0J6l4+qu93mO8Og6x1pDAv
 IZUnHeukz6kNaYD5H+IwMHz0PZdzjRjtie4/UZfF23UjYaj9B3vLPUYZva4RDJnjYTcjhtxyqnO
 ywxlQaLr657qFAM1Nn+dWGi+br4vRuiG02SRf/9VAgCcq4Ijgt1wBhjHwCRdmj0eG0S49o5GGIL
 zGZiBnYEz4ssDf1CgCFnY6QiJNbsZU8JbOkufgRufWVisIWDhVIe6jqpADugb7KXYYyUNKQr+no
 /Dz1EcOHSjyzzCLQnaaKU3Sus6EJ3SPsScTkFlNIdzCRfa+xIN6a4srKmiP2P8uZmqKmKGS52WP
 Oqkqukx8ZEGAeXVDjeWkGj7Hp3QJkojfQMASvirW1qVx4gnZ13aAJBC3wj/THRh8W0efdIwwuNZ
 8uKkX29J1MNGHM8+N5xzF3AWHyg+vGur1a4ftAChfUoZqx98FOrppfMWNUW7s=
X-Received: by 2002:a05:600c:1d2a:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bdb253d906mr123424885e9.8.1797856652549; 
 Mon, 21 Dec 2026 04:37:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm13097331f8f.38.2026.12.21.04.37.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:37:32 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:37:29 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
X-Gerrit-Change-Number: 2452
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2452?usp=email>
X-Gerrit-Commit: 6be0daadd352bfd612b8aa94b98ca67d19f39920
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 12:37:29 +0000
In-Reply-To: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
References: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MTY3MDAwLkk1OGVkZDMzNmIxZTE4OGM4MjQ4M2JiMWFlMDk0ODBjNzA5NTM3OGM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <59992dad61ee1905ebc0c999a7b9d34dcd51960a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfce3-000000000yw-1Q3G
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Add optional
 Landlock filesystem sandbox (--sandbox landlock)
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3443679817258957344=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3443679817258957344==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yhIvtv8PmMg="; charset=UTF-8

--yhIvtv8PmMg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Frank Lichtenheld ha=
s posted comments on this change by Frank Lichtenheld=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail )

Change subject: Add option=
al Landlock filesystem sandbox (--sandbox landlock)
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(8 co=
mments)

File CMakeLists=2Etxt:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2452/comment/95b1dc06_81344507?usp=3Demail :
PS1, Line 717:         "test_=
sandbox"
@arne-openvpn@rfc2549=2Eorg has been pushing back on us creating a=
 new test runner for every unit=2E So new tests should go into test_misc ru=
nner unless there is a technical reason against it=2E


https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2452/comment/6b5f1f3c_d457a41c?usp=3Demail :
PS1, L=
ine 956:     target_sources(test_sandbox PRIVATE
This got inserted in a wei=
rd place=2E


File src/openvpn/sandbox=2Eh:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2452/comment/22ad4211_09b6c407?usp=3Demail :
PS1, Line 47: str=
uct gc_arena;
Please include the referenced headers instead=2E


https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/341e42c2_8c6eac05?usp=3Demail=
 :
PS1, Line 83: /** A growable list of sandbox rules, allocated from a gc_=
arena */
Maybe we should include the gc_arena as an member of the struct li=
ke we do for others?


File src/openvpn/sandbox=2Ec:

https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2452/comment/e64deba2_5bf0cbc7?usp=3Demail :
PS1, Lin=
e 253: #ifdef TARGET_LINUX
I wonder whether it makes sense to extend this i=
fdef to cover more code while we only have this one sandbox type=2E All the=
 code above is currently dead except if on Linux=2E


File tests/unit_tests=
/openvpn/Makefile=2Eam:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/co=
mment/9738d0db_986f3a94?usp=3Demail :
PS1, Line 22: 	sandbox_testdriver \
S=
ee my comment in CMakeLists=2Etxt


File tests/unit_tests/openvpn/test_sand=
box=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/87bfd541_=
2fa12764?usp=3Demail :
PS1, Line 45: #define OPTION_READ (SANDBOX_READ | SA=
NDBOX_REPLACEABLE)
Why redefine this here? Can't we share the definition?

=

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/fdb37d86_32cd6e7b?=
usp=3Demail :
PS1, Line 94:         sandbox_rules_add(&rules, names[i], (un=
signed int)i, &gc);
Why not make it `unsigned int` to begin with?



-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I58edd336b1e188c82483bb1ae=
09480c7095378c8
Gerrit-Change-Number: 2452
Gerrit-PatchSet: 1
Gerrit-Owner:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lich=
tenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Mon, 21 Dec 2026 12:37:29 +0000
Gerrit-HasComments: Yes
Gerri=
t-Has-Labels: Yes

--yhIvtv8PmMg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">View Change</a></p><=
p>8 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0;"><p>File CMakeLists=2Etxt:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2452/comment/95b1dc06_81344507?usp=3Demail">Patch Set #1, Line 717:</a>=
 <code style=3D"font-family:monospace,monospace">        &quot;test_sandbox=
&quot;</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-w=
rap: break-word;">@arne-openvpn@rfc2549=2Eorg has been pushing back on us c=
reating a new test runner for every unit=2E So new tests should go into tes=
t_misc runner unless there is a technical reason against it=2E</p></li><li =
style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;">=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/6b5f1f3c=
_d457a41c?usp=3Demail">Patch Set #1, Line 956:</a> <code style=3D"font-fami=
ly:monospace,monospace">    target_sources(test_sandbox PRIVATE</code></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
This got inserted in a weird place=2E</p></li></ul></li><li style=3D"margin=
: 0; padding: 0;"><p>File src/openvpn/sandbox=2Eh:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2452/comment/22ad4211_09b6c407?usp=3Demail">Patch Set #1, Line 47:</a=
> <code style=3D"font-family:monospace,monospace">struct gc_arena;</code></=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">Please include the referenced headers instead=2E</p></li><li style=3D"ma=
rgin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/341e42c2_8c6eac05?u=
sp=3Demail">Patch Set #1, Line 83:</a> <code style=3D"font-family:monospace=
,monospace">/** A growable list of sandbox rules, allocated from a gc_arena=
 */</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap=
: break-word;">Maybe we should include the gc_arena as an member of the str=
uct like we do for others?</p></li></ul></li><li style=3D"margin: 0; paddin=
g: 0;"><p>File src/openvpn/sandbox=2Ec:</p><ul style=3D"list-style: none; p=
adding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/=
comment/e64deba2_5bf0cbc7?usp=3Demail">Patch Set #1, Line 253:</a> <code st=
yle=3D"font-family:monospace,monospace">#ifdef TARGET_LINUX</code></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I wo=
nder whether it makes sense to extend this ifdef to cover more code while w=
e only have this one sandbox type=2E All the code above is currently dead e=
xcept if on Linux=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"=
><p>File tests/unit_tests/openvpn/Makefile=2Eam:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2452/comment/9738d0db_986f3a94?usp=3Demail">Patch Set #1, Line 22:</a> =
<code style=3D"font-family:monospace,monospace">	sandbox_testdriver \</code=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">See my comment in CMakeLists=2Etxt</p></li></ul></li><li style=3D"mar=
gin: 0; padding: 0;"><p>File tests/unit_tests/openvpn/test_sandbox=2Ec:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/87bfd541_2fa12764?usp=3Demail">Pa=
tch Set #1, Line 45:</a> <code style=3D"font-family:monospace,monospace">#d=
efine OPTION_READ (SANDBOX_READ | SANDBOX_REPLACEABLE)</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Why red=
efine this here? Can&#39;t we share the definition?</p></li><li style=3D"ma=
rgin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/fdb37d86_32cd6e7b?u=
sp=3Demail">Patch Set #1, Line 94:</a> <code style=3D"font-family:monospace=
,monospace">        sandbox_rules_add(&amp;rules, names[i], (unsigned int)i=
, &amp;gc);</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; w=
ord-wrap: break-word;">Why not make it `unsigned int` to begin with?</p></l=
i></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2452?usp=3Demail">change 2452</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c709=
5378c8 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2452 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Mon, 21 Dec 2026 12:37:29 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--yhIvtv8PmMg=--


--===============3443679817258957344==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3443679817258957344==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3443679817258957344==--

