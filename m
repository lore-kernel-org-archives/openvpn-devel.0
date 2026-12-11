Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C679606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AefvbkzQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MPdx/3ry;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Wp9ZDzkk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XkuujtLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wCwNUAW99P9AgIzgNMK5WEgRYx/XyJ+Nb701J32A8Ng=; b=AefvbkzQrhMQU6AdcNG41+8j0b
	L+wISXBKp9ImwP9Q27/4IUb4JQABgTd1Jo8Qzty/6/S+kVTvxBRtNK37axRReyiY72vUuODM2d7UQ
	ORKtzYxiF3xDZ2C+1VR5MgECKyYyVbz9dd3zgw0EFjT7EMQOLqkTkCnXsUfBZWJwNHfM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc0km-000000007rX-0x50;
	Fri, 11 Dec 2026 13:33:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc0kl-000000007rR-2OZz
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:33:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TgGoDKeK9Y1v5nSk/z6DH4UdmUTgZmx+AclEk7wuY0I=; b=MPdx/3ryBLP9J7fF27RnosBTEp
 RWBSw7HqlpSGYjfo5mJEwm0HbrDCGL+13TYMPVCLX5dLmPYtgvEKCl/QcAr7uuu5MuWcL3kYeMz4U
 dgJUVm8Ao5ngr3iy5+3Tlxgdjm1qHIuxH+0NG0XfE8r9/0xH/vnp3qISF6ZSHWvzbCUU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TgGoDKeK9Y1v5nSk/z6DH4UdmUTgZmx+AclEk7wuY0I=; b=Wp9ZDzkklKfbjdi4SXkTbFAD1q
 aqMlWCSTp6QTe8dD2DG3985PiV1LGfpJGBtUQONGzCw6plerDnEJRuXK9PoH5o8qys0pTssReawQu
 qA7WhkyYFrM7JB9Ngvu3D6RxDX7Wkvojo2IKB/ripwLHPsXNH4el20jG/bwpf/L3lwd0=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0ki-000000008Cl-0Yko for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:33:39 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc29f6040eso5027935e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 05:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796996009; x=1797600809; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TgGoDKeK9Y1v5nSk/z6DH4UdmUTgZmx+AclEk7wuY0I=;
 b=XkuujtLi2rbAz0eAoqMLNb7IqXy1fIziS9oJfX3AFwL6gIWjnqH6ZXTrWPRUfiuJCy
 SAWV41K0hn7xzbKab4B3Fn330SX1c13WZOojpGcGh6QKXviq7KSyMvll2hVsjOh1U7Sr
 ArwgI0LaWn7/zVz+1X7BvV012eiLr+6oaS3u9Me26lpAebUzF4SaPRE246Tjuh+D35/K
 IshyUN8SYPRfQywuB3C54U6ykbXoJ+TByn0wlxDVx2BP1hNgudId7WpHwYdfE1xDTsv4
 fMQnHYxgS3//Z4r9iUuYSSvqPlc4t75EevtDYjZgjdsS5+MnDboHamAydqWQjdnLKmZR
 MSsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996009; x=1797600809;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TgGoDKeK9Y1v5nSk/z6DH4UdmUTgZmx+AclEk7wuY0I=;
 b=h5Qk2hNoF6KI7l/Njs2Lpd33NP2/ZrV3wRy1fC3Z7/HQD9MoU3l/mfvgpRuYM1/8NU
 1U/9+uqoV4X4xfE8fRF5VUHkRNigvXR9hG3FR5RjE05E2xhbt7yblSkLw2POx1iX+grM
 uusJNs8ACSv2UOjvRxJ+Msgml3NdEAoSWp21NPtz+LKM3mHJMakmXUi1pN2XALP7trMs
 0SzcGyxmc4qUYHfQDnsxMesLLpmMLgljkAHIi+pfWBGasSxMYkXLugyx6OgkjYj/eQqI
 MET3AaXSOnmyti+k0oL69gDAAI9F3DF/X/9RM6WBnQOiT3ChYZwmbIFeAJfwiMDXoSrM
 lz2Q==
X-Gm-Message-State: APuU4Z8SSlSOte8GkmMJetQzT7Oh5KaV33EzZqlCNumf0DcLbqU259f+
 6xoPf/ntes/hZs+GEx2eLYl3qYEzGj4H7qrCp363uUh/SgRn2JQJ+IYK0fMeRN1ny12F96ZtT38
 XXdpqmM/0UAOx6Yj9I9sCkX04ZZmklFGQulpaZQF0dy+Ye6D9n8h/UXL6J8TABZ57yyxJIPu7Nu
 Kq7V45og==
X-Gm-Gg: AZFdTZdLQ2ZL5rSinHNFv32LmeCrnis39dJKa9QhvgpJ2x+Vbq/lOktR0WvyZ93smxh
 pWs+Em2gc4DQhnlusz70ZHboqxj85d+oDSrqPQHYDCJfsit6V8B/Alo0GY4sLbFfH3UPQHPb3oC
 PCohX1EtlxUa21Hnodr7I4Be53OIuP4nmPmziu4L1qIcZsD7lChD9v+a22ENR1kuBSQ/YjYEutI
 lUP4ux9U+IPwrcELUnLbiNgyxXjAmMNLka0IMvq+qMBFuhmPudQ2H3Ff9pjGYaxI5ZKhRArVhaH
 i5tIge5mYF3W0dktir0GeTevu9MdK1rlvUFfieHrzgecyVqHtkiqu+5yVbKsKVigaaP37bJkqwc
 ljkVRR9/wR6oRmEngNAfXyvb7rkwbkvQpH1YiitWNuzFugRgEofPsyzQtnUbk4vLhi2YaIK6p26
 JvN8kL6rygOT42EbnZrnzie66IKKVa3fNwN1f11pC/huwyp/PON4BnmNVwuh2RiakxwV2KtRaJU
 iIrxJnOWsFJ+gTA9cl0qINL5BFbU71adCuKaPrSL2G1UQ4t1Zz028C5na9sW1f1ByWID5Z3Tvrs
 vM+rwp/mbb4b1+M5uqkV6KHRWdSn6d4xr1OwHmCyFTAfMMgX571F6sGbVK9FPRka5tgkzzy8cv3
 nEoYJebjpCmHZUpcunqUYikdwfCVhouVxJvtoLRMTtdCIim+dr04tm82ClcctFPLRhSpoOBoO6b
 FB5RUDdnVHKQ8O7su5KXKUw3Fliv/gcroUgdTR
X-Received: by 2002:a05:600c:19ce:b0:4a6:44b:2593 with SMTP id
 5b1f17b1804b1-4bc27a3f220mr49485805e9.29.1796996009389; 
 Fri, 11 Dec 2026 05:33:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cabasm5993668f8f.37.2026.12.11.05.33.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:33:29 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 13:33:26 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 492f6082dc18ba60dac415c40e369c6359cad01a
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bade02cefbab64eaf002c919f673fe60b6838450-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc0ki-000000008Cl-0Yko
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: mtu: Make BUF_SIZE
 a size_t to avoid conversion warnings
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7177524433071224360=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7177524433071224360==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8XlfWfYKxw8="; charset=UTF-8

--8XlfWfYKxw8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2418?usp=3Demail

to look at the new patch set (#2)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: mtu: Make BUF_SIZE a size_t to avoid convers=
ion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


mtu: Make BUF_SIZE a size_t to avoid conversion warnings

It is only used=
 as argument to calls of alloc_buf(_gc)
so it should be size_t everywhere=
=2E In the case of
reliable_init this call was indirect, so change the
buf_=
size param to be size_t as well=2E

Change-Id: I027a4a354b355f562849b20a893=
f3121946b9ad2
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
--=
-
M src/openvpn/mtu=2Eh
M src/openvpn/reliable=2Ec
M src/openvpn/reliable=
=2Eh
3 files changed, 3 insertions(+), 3 deletions(-)


  git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/18/2418/2

diff --git a/src=
/openvpn/mtu=2Eh b/src/openvpn/mtu=2Eh
index 8f07e75=2E=2E5d98ffe 100644
--=
- a/src/openvpn/mtu=2Eh
+++ b/src/openvpn/mtu=2Eh
@@ -185,7 +185,7 @@
  * d=
ata=2E Also crypto needs an extra block for encryption=2E Therefore tailroo=
m is
  * larger than the headroom=2E
  */
-#define BUF_SIZE(f) ((f)->buf=2E=
headroom + (f)->buf=2Epayload_size + (f)->buf=2Etailroom)
+#define BUF_SIZE=
(f) ((size_t)((f)->buf=2Eheadroom + (f)->buf=2Epayload_size + (f)->buf=2Eta=
ilroom))
 
 /*
  * Function prototypes=2E
diff --git a/src/openvpn/reliable=
=2Ec b/src/openvpn/reliable=2Ec
index b045b1f=2E=2E21aed2f 100644
--- a/src=
/openvpn/reliable=2Ec
+++ b/src/openvpn/reliable=2Ec
@@ -317,7 +317,7 @@
 #=
endif
 
 void
-reliable_init(struct reliable *rel, int buf_size, int offset=
, int array_size, bool hold)
+reliable_init(struct reliable *rel, size_t bu=
f_size, int offset, int array_size, bool hold)
 {
     CLEAR(*rel);
     AS=
SERT(array_size > 0 && array_size <=3D RELIABLE_CAPACITY);
diff --git a/src=
/openvpn/reliable=2Eh b/src/openvpn/reliable=2Eh
index 7b6fced=2E=2E7f05d3e=
 100644
--- a/src/openvpn/reliable=2Eh
+++ b/src/openvpn/reliable=2Eh
@@ -2=
62,7 +262,7 @@
  *     structure can store simultaneously=2E
  * @param hol=
d description
  */
-void reliable_init(struct reliable *rel, int buf_size, =
int offset, int array_size, bool hold);
+void reliable_init(struct reliable=
 *rel, size_t buf_size, int offset, int array_size, bool hold);
 
 /**
  * =
Free allocated memory associated with a reliable structure and the pointer
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I027a4a354b355f=
562849b20a893f3121946b9ad2
Gerrit-Change-Number: 2418
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--8XlfWfYKxw8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/241=
8?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">mtu=
: Make BUF_SIZE a size_t to avoid conversion warnings<br><br>It is only use=
d as argument to calls of alloc_buf(_gc)<br>so it should be size_t everywhe=
re=2E In the case of<br>reliable_init this call was indirect, so change the=
<br>buf_size param to be size_t as well=2E<br><br>Change-Id: I027a4a354b355=
f562849b20a893f3121946b9ad2<br>Signed-off-by: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/mtu=2Eh<br>M src/openvpn/relia=
ble=2Ec<br>M src/openvpn/reliable=2Eh<br>3 files changed, 3 insertions(+), =
3 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/18/2418/2</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/mtu=2Eh b/src/openvpn/mtu=2Eh</span><br><span>index 8f07e75=2E=2E5d98ffe =
100644</span><br><span>--- a/src/openvpn/mtu=2Eh</span><br><span>+++ b/src/=
openvpn/mtu=2Eh</span><br><span>@@ -185,7 +185,7 @@</span><br><span>  * dat=
a=2E Also crypto needs an extra block for encryption=2E Therefore tailroom =
is</span><br><span>  * larger than the headroom=2E</span><br><span>  */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#define BUF_SIZE(f) ((f)-=
&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt;buf=2Etailroom)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define BUF_SIZE(f) (=
(size_t)((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt;buf=
=2Etailroom))</span><br><span> </span><br><span> /*</span><br><span>  * Fun=
ction prototypes=2E</span><br><span>diff --git a/src/openvpn/reliable=2Ec b=
/src/openvpn/reliable=2Ec</span><br><span>index b045b1f=2E=2E21aed2f 100644=
</span><br><span>--- a/src/openvpn/reliable=2Ec</span><br><span>+++ b/src/o=
penvpn/reliable=2Ec</span><br><span>@@ -317,7 +317,7 @@</span><br><span> #e=
ndif</span><br><span> </span><br><span> void</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-reliable_init(struct reliable *rel, int buf_size, in=
t offset, int array_size, bool hold)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+reliable_init(struct reliable *rel, size_t buf_size, int o=
ffset, int array_size, bool hold)</span><br><span> {</span><br><span>     C=
LEAR(*rel);</span><br><span>     ASSERT(array_size &gt; 0 &amp;&amp; array_=
size &lt;=3D RELIABLE_CAPACITY);</span><br><span>diff --git a/src/openvpn/r=
eliable=2Eh b/src/openvpn/reliable=2Eh</span><br><span>index 7b6fced=2E=2E7=
f05d3e 100644</span><br><span>--- a/src/openvpn/reliable=2Eh</span><br><spa=
n>+++ b/src/openvpn/reliable=2Eh</span><br><span>@@ -262,7 +262,7 @@</span>=
<br><span>  *     structure can store simultaneously=2E</span><br><span>  *=
 @param hold description</span><br><span>  */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-void reliable_init(struct reliable *rel, int buf_si=
ze, int offset, int array_size, bool hold);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void reliable_init(struct reliable *rel, size_t buf=
_size, int offset, int array_size, bool hold);</span><br><span> </span><br>=
<span> /**</span><br><span>  * Free allocated memory associated with a reli=
able structure and the pointer</span><br></pre><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">change 2418</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I027a4a354b355f562849b20a893f3121946b9ad2 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2418 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenhe=
ld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body>=
</html>
--8XlfWfYKxw8=--


--===============7177524433071224360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7177524433071224360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7177524433071224360==--

