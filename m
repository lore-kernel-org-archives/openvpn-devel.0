Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30825606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=avbA1DBs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NaUx+6Ri;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Fuz5Nc6c;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HUAskS7I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJTX2yJJIOsrmfXE4VhiW9grbYeBOKoFps3SJ0sK0c4=; b=avbA1DBsKowAsISt5S/zUIJSYi
	jduTnK81O6bJjqG66adYCYCJHz/aGxHnajAzn0+vsWCD0ARhxjc/DmYsCoHF1jPRDEUZQQc3+yOg6
	LDhxYPFpZwvp7fvpOfqsC0vsmHbchNrtkOHlBXEJbkkU/c3lbFLPATKbAd13BI+JpPm4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ6pq-000000005sv-2VMk;
	Thu, 03 Dec 2026 13:26:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ6pp-000000005sj-1nYu
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:26:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1iej/FKZhLBOs5ihTxtY72WTInl+GchuM7x7mdih5EQ=; b=NaUx+6Rio6ZLy9ijwUw4SOKVWu
 hKa6arm8rnZVnUTKNlTSPDdEWPy5GiiySKNyE6Ax639X4/zyXGt6u1m42irWuM6rG76grUvcqnCzK
 Zkscg9S8SZh3aQ9aoy9Fkzc1yXYuZfMzMfz9UiaVjFAVdTUG+5RRExBQF9BLG32HjwqQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1iej/FKZhLBOs5ihTxtY72WTInl+GchuM7x7mdih5EQ=; b=Fuz5Nc6cdj6O7CBY8LrcK9eH/Y
 RI3mPbQjVHlt3m07osF+d0ADMvntbrr0ddRZGTkIxwSxcNHqR7y70wKHYevQZKQQCD0I8uGsIuFEN
 JTpkz+wl/IxIxftGZtka27LkI3OQDNwFnb99yCraYYi3IwfYlu+Bi4CjmyJeFCdFeTwg=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ6pb-0000000022E-2WHj for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:26:43 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so111054495e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796304393; x=1796909193; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1iej/FKZhLBOs5ihTxtY72WTInl+GchuM7x7mdih5EQ=;
 b=HUAskS7IXEot+GAoLP1ZlCZAlStXrFKGcplvYFhyNKtZnrtdVj2NzYMZ3JMpdZq/nx
 ICP8ThNGcGKCXOv0myNTnvgzwA+TeYAA59BXimmCcXpK2SeP1vrIA3lDw1uM1mzlHflL
 waLHPtHJcSG8EFtA7ydYxyj34l8bv50iBiFiNrG58hHOjcLeJ2lb9BJMSLxGP52oq1H2
 aMpEtLrIPR42Kq/mFXtfBeS8BVqTvorRqH0MXow8uaj1d7t6X8AawF/z8NFx4uXiQywc
 j84BtkLyOZ8eJ4L3StEF+VhEMRlCeEcIdFTtjNkXc/O3es6B19GYd1ZCnz9McncrOXR2
 3tUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796304393; x=1796909193;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1iej/FKZhLBOs5ihTxtY72WTInl+GchuM7x7mdih5EQ=;
 b=WNbnltMyUgNFQ+h7Kkyq/cDWX0HLIWgFbppvB/4qTxWNezM9WHVNncCXo+w/8UhUId
 7Z7HThw7pGPDr5hyfi3nsZ63O03ai50XyoBtUFY+ct4H6PbKmpaSfT7zUkw4mWJC+1GV
 Ad2v9WR1TxPs72Apn2eiZBJQNOUfTwGf3aNjfgfRSYVXlkc//bkNfUBgAO1XyHBI+8KO
 2EWvkaqg/08h+qxFG4nCHRO0omz4r0HbK0EZ5VmfM8Z0GrangHhNN1/SJI6yuRBy61pN
 R5L4BHz1+gX2zn066Ki1SIN2rDMB811t3LjWcLyNe7hi+DNUlVOIGBPoOs6N6O4Q8bMa
 kwnw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQnNhDZVpOhmRaLQArcirAKSIOWHwxgglM1GMGhPIbdYNrUTp4wDQPGaN45vPNZpJu7Jo66WVEmWTybTjd@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/irtJlWM3Ax0kbqHnz32BPOtVCYlqK3/C8bK2bgHaNxHcuF1Pl
 +CzWgZOrV9XmfZbvylYmw3Ddtxwzf+6lgdIaLNDATz0FBjJesdvdNegj5p0BbiXQzn6gqV/Hx3h
 LDiUeh0IP8YK9Emtauw8lkYCynMogVRZ+g5AEglHvouG5i+mUl2qC5hTnbqShkn0SEQkE
X-Gm-Gg: AZFdTZeH1z4xtPOgNpb4hUpWsIq+ekvL36jgj/zS/AxgYzae45+3a3nRiUL0XOCq5V/
 5yoSTK3uPRb85IFRfYQcI4ueT/GAGaHJVd7sVRv/G2bq3kpGS4YELnfZcei0PBmDLmnYCvL939H
 EnP4OfJmBywW31GEqFvL+ST0ZZMm8q8xz4pGcE+SjhMPgGIRcq4Z66ToKhpnd9A5TMwVkg3qFu5
 RatF8mozf9uuFSSy9zM4Q4b0mfsHmryPDXBYZj6idSCc439UM08syrlGIXOhDgKJKsV6RU+zwoT
 SqWeGK3VuHLQixfoU5DpRgFfhR/+121HqkqzKlDODA12BRCkv6DXtFIucYef5kEtpv0hfCdyN+v
 3DJri+7m3LdQcAPBmqBn7R5OtF1wz/mPc02b3Zfz5MZ6ue49NJTJQ3My7AXEAYwRszeF3HtYVa3
 lDdPW3JasY5YqzehyeI7mpkyNgBB39Dk80UJNnZfuQlPQwzEkOLEBFL+x+q6J1VL1PPrcF12YDU
 0goyONJ9A1PoTKGYHw8yDwdkhc58FpEdulTuow1frPtchEBzM3stG2H17Vhyy9B1VX30JecgT4t
 oZ5jG/BbfwEiKGAy02ePtWtQkOUqAVL9V+SmUGxdL5ddrfz21MNeHhFYktkk+kXEFs48VRcGHj4
 hslAUO03cezWiuHh72lfWkeLtMX+O8G3fBB2+T7IbOPcMAnle5IiGmh/Mf4gxVjKTMuylbsh/Jq
 25ZlkezqcFNT+ziA==
X-Received: by 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id
 5b1f17b1804b1-4bb8880e599mr843521755e9.8.1796304392945; 
 Thu, 03 Dec 2026 05:26:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad644140b5sm80494296f8f.17.2026.12.03.05.26.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:26:32 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:26:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 13:26:31 +0000
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <edcd0fab93980c0328c9b6da71b5b86874d666d7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ6pb-0000000022E-2WHj
Subject: [Openvpn-devel] [S] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.3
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1424969972330455697=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1424969972330455697==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="U1CS6iuKkSE="; charset=UTF-8

--U1CS6iuKkSE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail )

Change=
 subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review-1

(1 co=
mment)

File tests/unit_tests/openvpn/mock_msg=2Ec:

https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2394/comment/caeaea2b_cbefdcbe?usp=3Demail :
PS3, Line=
 40: #include "test_common=2Eh"
This file gets built into tests/ntlm_suppor=
t with `-DNO_CMOCKA` (probably why the `#include <cmocka=2Eh>` above is gua=
rded)=2E

test_common=2Eh pulls in `<cmocka=2Eh>` and `<cmocka_version=2Eh>=
` so it should move into `#ifndef NO_CMOCKA`=2E



-- 
To view, visit https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail
To unsubscribe, or f=
or help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Ge=
rrit-Change-Number: 2394
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Thu, 03 Dec 2026 =
13:26:31 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--U1CS6iuKkSE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/openvp=
n/mock_msg=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394/comment/caeaea2b_cbefdc=
be?usp=3Demail">Patch Set #3, Line 40:</a> <code style=3D"font-family:monos=
pace,monospace">#include &quot;test_common=2Eh&quot;</code></p><p class=3D"=
blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This file g=
ets built into tests/ntlm_support with `-DNO_CMOCKA` (probably why the `#in=
clude &lt;cmocka=2Eh&gt;` above is guarded)=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">test_common=2Eh pulls in=
 `&lt;cmocka=2Eh&gt;` and `&lt;cmocka_version=2Eh&gt;` so it should move in=
to `#ifndef NO_CMOCKA`=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">change 239=
4</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: If=
aebb8f5e7245c505a29c87f917f92bf16fa8027 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2394 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Thu, 03 Dec 2026 13:26:31 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-L=
abels: Yes </div>

</body></html>
--U1CS6iuKkSE=--


--===============1424969972330455697==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1424969972330455697==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1424969972330455697==--

