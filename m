Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63E3606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j4GgC8ti;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y/y6aEZy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IpwzgKlo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Zeu9hC4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AbHsZr8y0OsYJUOZcFcCtRAKSMZTTICrXyhKnbS+p7w=; b=j4GgC8tiZuuNK/J2Td4Fu7c6Tt
	PfFklNwllfeeGDEC8W6A2L2kBZtLqK7HXihVQRd7DTYddYo89xZ9UO51F7xBBTZ9KwuiDkWyGI1Wq
	caoKkHmt0hnjZXjZBnt0V1Jnpdac8ScqXkav/KywIyRVjUEfsCD43qjPVWGYw7dqiQ7E=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xglEf-000000002ay-03hk;
	Thu, 24 Dec 2026 16:00:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xglEe-000000002am-03k0
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:00:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZWMqadYDYxGwtan9A+VNZqQpPZo3dcCromb9zbmG3Ko=; b=Y/y6aEZywBOALr4T7iZ5jUPTAw
 2KdnqPrl33VskHw5ye8tRUmRrAirxgelElqIUpDF5DRQAwQbgrPS5aJ57ZK1I8hXlJhIi9RAxiKGh
 PnpIXiNaiHr5lJMMekdZv4av+GOB1LwtTbIRUd8b6Gv5hmn3umxXDuttjatEb9d3EAQ8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZWMqadYDYxGwtan9A+VNZqQpPZo3dcCromb9zbmG3Ko=; b=IpwzgKlo4HpDPeRRxE0Xx7D8hR
 gmLKlqGMneVOrdfcYiyc4v1zgOMVSGuTUljcYlaKVe8EqD5hhFicZcQIAU4ZK897X1bO+CRr1AxOL
 1AI0i6AONkyTeGSh5AkyOGv/Z/icmTvFSxW/MBeBdBMhIMimjQFNTel5Zj/JwkJit2EQ=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xglEc-000000000wU-3KnF for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:00:07 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4efa7b71a17so2444418f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 08:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798128000; x=1798732800; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZWMqadYDYxGwtan9A+VNZqQpPZo3dcCromb9zbmG3Ko=;
 b=Zeu9hC4dpvfU2aH6T32bZzNT1pwx15S+jPHjeAulRsBvsQM8dvTo3tFSjO6H9OpImx
 IptGTx8HEy5W+8waGSnChNxGZvl4dBtiwsCvdcBNGPvxTn0hkx0c4qE0gi1Q005cviQz
 2N4LIJar+Cd/AJ35WP3TABGJPDFb+GSHE8QTnEC1oqat6YDhrveP81urN47wn3Jro0O4
 OXCrwk7R8wG2G8syGj4VFD7InO4bFbvK1rnnaVzGk6kLxomk6MHLPRlrbY2k5wcPaXJR
 2Q0UvdUZE7z4wlta3JLjRmeR8VjPuhKY2cn4w0rchixUhmpNGeL85EjcGNIo1Zf5Ousr
 8PLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798128000; x=1798732800;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ZWMqadYDYxGwtan9A+VNZqQpPZo3dcCromb9zbmG3Ko=;
 b=HfYs/xqkMmbABJOrB1A2QN1RcMOpMJpYXsQpMQFJJJiTPHlydxTj9LFpW+j/5yJLSH
 75XGFYhPLI9tmPc88maHVhYWY6ZrEUSeL7sVie1G0v1d+wohyc6NPE6VRa9VyqwiR2lY
 IrmCqCd98vYdq4CUhiOMemm8SMdV3bAaXNgSIwlzNP/E2N85hv9r06xgZ1QzX/Awoq2q
 vYr148eOyEgN7kmlLRunQoyiIzbFa03WVJDcus98Jr4iNqUTn8tXWs3OOTB5RpCuoHzm
 w7hfpfTaZz6WaIFyn9fYOEKk0BURF5KdtONRQebOl+o50JrGilNo+Q3NccHMeOhr/TAZ
 WWoQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHP8lo0Al4nuc5BrTCDiLDPAcOZX9fPYMC6ahbW0+5gUL5U6osMc/vFmpZe6ZCCkWds1f1smxCU8CC4E80P@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFZajCXJ3AEair89fISYQ9zfppb5qjGK15wqfFbRMzaIWTlbJ2M
 kGZhHHd2PPeLr8hpqkB0t5yjaoHIUoo/6mtQuZUMAf8X7TrUd+MRoYRDaTCXlLoG1Yke/cn3Ckd
 2yh3+dPo1cLmoTqL9dd4d+xBkVkHYJNoLXVlH7+zhVXbj3Ilm7v0mYf0P+xX6h7SDnCWg
X-Gm-Gg: AZFdTZdCvkZNu/Xbq2IYxfvqI76+04iIlp9lIE8de4v7mmKJDpHqVUZwSSBUjqsm/e/
 RPNYJ6KKHFs1hNWQpy3LwstYDkKm+nyLTrd/h1nNy4iEj0hK5QWfuGmSdUnNTRvmBhRe5uR7aFs
 JRUM/GxxRrxi83cpH7Y6r8WOVovDhC3Dcmpcvk6iKadK0Zkv8PVDotBqrkMCa/T37ksm/9CGkxc
 BEoioHEFv9B4ynWQRTQZBEKbJpEIUqqFKR0ak3ao3gRtl+cyqLzqKmtK1s4EkbLUB9j/zUZOAZt
 Ql1i6Jdy8iflonMhyxBN7vvDClUcbYg+sP1rkffcZjAD0IzXdgxAGDcfND9Iyv1MtXm/Mi1IYTb
 ojhH6DPPaxxx3CS/pSdOKTDfKFU9L8fXZJAMXU12eWzqvm5TyMFZctKW2MKCVLQbnYBuRTLY4X/
 IvkBweGhKiIJkirLENHysav/T0MI5/acMrAj60Y+JlQg0YSfHVm1dGF6I3mYbPh/RbZZjFYPJ1v
 ViNEWlxr8FGgzk8tTJeN9jZzKRyEI8zQu0fCAjIoAxIeUU06AZCs0MeBSo/vYaCoAMFkQeky8P+
 OCCNF4137rw+VeBBv70WJpczBlJQfersshkUUNBhzhdAVR+KAIQnR4B15Xg2SId5v4v1vqvRMvq
 uBxL8aux70zZHh86oBFwq93Up0auhBKZ0AahMqq+225CMwxWg7ugHUVexyv0fHj/EVMzTnqaCcx
 L3pKTJ6WRwBy+yDGhuxxv5rP6is+uFXqMmbyFg+A==
X-Received: by 2002:a05:6000:41d1:b0:4ef:a931:2d12 with SMTP id
 ffacd0b85a97d-4f00e1d6b87mr16265456f8f.47.1798128000048; 
 Thu, 24 Dec 2026 08:00:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee0bsm17006372f8f.4.2026.12.24.07.59.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 07:59:59 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 15:59:58 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: 876e2c57830429aaeedfd536c46428f359a3c57b
X-Gerrit-Comment-Date: Thu, 24 Dec 2026 15:59:58 +0000
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c8bb3f2de40b9d6d023e3be45069eff862d79524-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xglEc-000000000wU-3KnF
Subject: [Openvpn-devel] [S] Change in openvpn[master]: test_user_pass:
 Don't rely on symbolization to ignore fatal error leaks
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7486723105821409055=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7486723105821409055==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="l4/KKysFcFI="; charset=UTF-8

--l4/KKysFcFI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Gert Doering has posted comments on this change by R=
=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?us=
p=3Demail )

Change subject: test_user_pass: Don't rely on symbolization to=
 ignore fatal error leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 4:

(1 comment)

File tests/unit_tests/openvpn/tes=
t_user_pass=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451/comment/e=
982204f_21125d27?usp=3Demail :
PS4, Line 256: static void
I think this need=
s another round - the comment about `expect_assert_failure()` is moot now, =
as the code now calls `expect_fatal()`=2E  OTOH I would actually keep the `=
/* NOTE: leaks gc memory */` call so we don't forget on the next round=2E=
=2E=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
1?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id75e60fd8=
d6d80df75726a7cd1e419308e6d2664
Gerrit-Change-Number: 2451
Gerrit-PatchSet:=
 4
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Thu, 24 Dec 2026 15:=
59:58 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--l4/KKysFcFI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Gert Doering has posted comments on this change by R=C4=83zvan =
Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
1?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File tests/unit=
_tests/openvpn/test_user_pass=2Ec:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451/comme=
nt/e982204f_21125d27?usp=3Demail">Patch Set #4, Line 256:</a> <code style=
=3D"font-family:monospace,monospace">static void</code></p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I think this ne=
eds another round - the comment about `expect_assert_failure()` is moot now=
, as the code now calls `expect_fatal()`=2E  OTOH I would actually keep the=
 `/* NOTE: leaks gc memory */` call so we don&#39;t forget on the next roun=
d=2E=2E=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail">change 2451</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id75e60fd8d6d80df=
75726a7cd1e419308e6d2664 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2451 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
=
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc=
@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Comment-Date: Thu, 24 Dec 2026 15:59:58 +0000 =
</div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div sty=
le=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--l4/KKysFcFI=--


--===============7486723105821409055==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7486723105821409055==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7486723105821409055==--

