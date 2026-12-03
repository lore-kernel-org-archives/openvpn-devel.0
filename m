Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC446606A682
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hNQzwser;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iC/06gB3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h6MUOukY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bSHcFQ55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JX5jT2XlN8sAif+/PySYO9D84dQ/4Jf6w7qvz73jDx4=; b=hNQzwser6lzjWWokUoRu0B2Jew
	4CHIHpnJk8eXMgHkTg6Wi80kgUsGl9V7wMm8zCsmGuEo0D3NWB8DZX3TzwWKhQtt9Xu/DREeqfuLM
	4KKK3LD3VMNzp/d+qOk5d0yboS2MoHJxQ4BLLUqeMbKwoWqJ+ifNeawlD49I5xbrrTBU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ5qn-000000001MY-0WRG;
	Thu, 03 Dec 2026 12:23:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ5ql-000000001MS-25Kd
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 12:23:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=duy2T1b1cXrGgauaLKryZpITwJJVS+/WbysuRKs4wTs=; b=iC/06gB3bP7tfFJ6NspDInh8ww
 HsU3uvStta0rmgc6oOtpb32EPLpuzs8Y20df1Dool3Kn66ig7C2VzlILhZq18nUk7uHcsxEz4wepA
 pmrvYHwb/ZEwXpAD3n/J8Ci24qq6Zmu3e13DHHsVkYnh21vUilCz2DuQOgfscnXWgI3U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=duy2T1b1cXrGgauaLKryZpITwJJVS+/WbysuRKs4wTs=; b=h6MUOukYwSb+iKz6VlU7uyxGeU
 +S5OPyE8UzqicSuSY+io/PxpoPwaC15I7Rl6XgoZyFlHxKgIMg/b3dH2bd5Mx4OJHuXkdej+WoDSZ
 Fgn4c92AO6gdtuwgu5VLe14+it7MDYPFq3hJbCU4riJnjxZEjTUvrr4BIO9GN6txh7zs=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ5qj-0000000067a-3VD9 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 12:23:47 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so131120395e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 04:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796300619; x=1796905419; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=duy2T1b1cXrGgauaLKryZpITwJJVS+/WbysuRKs4wTs=;
 b=bSHcFQ55zXVgFov52GvFJih860clX7I7bXeG+DziICO28w2mDEA0a+hEhQ8+BuAIvE
 VXFna6UdYDAHgwynM9UeGB53KwJoAOE2/see2K4Jw49fk2HgFb+f8zt+dNlnyyd9I3z8
 BCBIoEw0zx0Utms56Xcb4+sgxiPhX2Tt9l0FEOSsKtmq/I6iF3dMdgDuvMtW4uohTKdl
 +xNOXZigQ0YF0xPmRCp/mmC9uXQyjFAuMuprqXMzWQYzOVh2nbaqGu3zQOctE7NzF0M9
 1dFAOHh4ud3Qrr4QKXHKOgZd//1A2HfTigg9QExIujAZzU3f8Da6hSInALjgUifWAXst
 xrWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796300619; x=1796905419;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=duy2T1b1cXrGgauaLKryZpITwJJVS+/WbysuRKs4wTs=;
 b=NNOGMUlohI56tSAkIV/4e5UT5ZNsL5BbdYKxs+9ESXMy4PnY0xj1NdqW+ol7iyhIXz
 ZhXHO2is6G24r+Vv6QCrVCMoDl2Cc9PpkTYNrFfYEzPYW6Zt18idWt33Gknpv5dl8QmN
 R9fMi6KOSx8rPNCDAEQHX8d4ZPen1zeJd7xx9njt6/VUss3Bws5nn84w6Er6w5AWWUqs
 WA3CpxWMfFjsvuKbfXbSTrRrSadtu6M3+0xudf7N8A6SwtTy+n3mHgYGcMCE945Z0lfv
 jHZQvxOR+fKJZ8gJP+Unid2xfbar0ubrJdhW/Lv1uB64vxo5h8UZcAeO5/QnUJydeSZ7
 k66Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE05X8l/aZikn/hxD56S26FNlvBLK6ooZDvM2qZgNVHKlCt0dK+/yN3AC+5XdumdSc4mJgKY0H+VbbwRlhF@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8KfHAl1v+prbWWcNmXAR5npDAQMJ095illYajTGKyokI+qaySI
 14xWiuVXu6MhiLzpMyLWZBcxXu66qSF4+/AIyrpIAJlLJFEUMPJ1GzKPksTdmfh65khhrIS1A+E
 rZ5vcluUKvl+JHzFsR6HuaE/fQNpVlGj9qbju06u7tAQOJcoi9+hxdXz+1ZcJgVAHj52h
X-Gm-Gg: AZFdTZeLDZsPCCm8AELAaHpz1MKzXBTVlq1WVjNjHrEELlyvGPgZ9RVjifiblQi+bY3
 eYlN5WMdhVKTvTZIiL1bwbD4CfRMVoGqIL+bAMfB3AnsZyCYqbzhXYICHyRi62uzLBMvzIYeMFJ
 5yaYmQEzlCFM6e6dGjxMfNs3R/5vN66dWc9JgX18x+pnlG7zPT3eQntL/tNx6MgKIKwcMDqi8px
 zeXuAeMtx+2yXtm0Xqwsbum+w1RHoRaV/zmN8drThcl90eGujL/bhEKl2So0BM/4jbnR3e4yiZN
 mP6U5xicGfFhmv0f1RRPUapYurHweqBt0P8pOKEEm/wWzb1czZfV7pGlfr2HkxUVzM446weJ7Ry
 4AeuKais83hJ3Vbl8AaGYHVIZX9sybktqItSeLAkdESrqd92OwnYmumafRwHTb2bS5Bo28UG3Si
 KlUn9f2hqQwBd+K00XJg2QPCkKztru5S8GGJeQPYS+QHnEnfFkqwVDWKz0qmEKzodaVLiRyrO47
 RFVO/ykCBmwXyqwy/JWJUBBHM9t64hA/2WaPG+nkjbE9TzRHhkFbI0kDg2M6AeN1nk8aMqncKAb
 I77eF/Lsoluabo5LLRgpt8nYyZgTCNlfYJ4CJO55oqJHMQ2D3JrNigrA54b3d3vum8ryMmvzNit
 uLibyVpXPIwYDBtabCpawgaHD/dp/x2tdRZ0U8X/Yc4q2gqJm6g6ZLv8CEGHEZ7QzKIGqIhGcxV
 GFh7h+87H6g0hU9g==
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bb8892da25mr839462125e9.22.1796300618955; 
 Thu, 03 Dec 2026 04:23:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm85699023f8f.58.2026.12.03.04.23.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:23:38 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 12:23:36 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: a2e9ea4e631cd8de552551b540dcef2d6a756d37
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 12:23:36 +0000
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6dda7a2c2f7495141b9448c2fe745e563b072b8a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ5qj-0000000067a-3VD9
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Answer probe
 requests on the server (P_CONTROL_V2)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5380867736983666426=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5380867736983666426==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6rN3SEBa1hw="; charset=UTF-8

--6rN3SEBa1hw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov, Ralf Lici, R=C4=83zvan Cojocaru=2E

Steffan Karger has posted com=
ments on this change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1744?usp=3Demail )

Change subject: probe: Answer probe requests =
on the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 32: Code-Review-1

(7 comments)

Commit Message=
:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/e74e6923_c06a305=
c?usp=3Demail :
PS31, Line 36: the handshake would no longer take=2E
But is=
n't the cookie tied to the server clock? While the replay window here is ab=
out client clock drift=2E

In general, I think --hand-window represents som=
ething quite different than the clock skew window we are willing to accept=
=2E It doesn't feel right to tie these together=2E


File src/openvpn/mudp=
=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/10550adf_f21=
acae7?usp=3Demail :
PS31, Line 104:     struct buffer payload =3D alloc_buf=
_gc(128, &gc);
Why 128? Can't we use some constant value that is enough?


=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/73479524_21007ded?u=
sp=3Demail :
PS31, Line 282:          * know a reply is going out, so probe=
s are capped like resets */
I had to read these comments about the rate lim=
iter checks multiple times before I could parse what they said=2E Frankly, =
this reads like "LLM, be concise"-language=2E Can't we just be clear about =
the intent here=2E Maybe something like "Check the stale budget first=2E Re=
fused stale probes should not deplete the main budget=2E"? (Or did I still =
not understand why this is done?)


File src/openvpn/multi=2Ec:

https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/e575cb62_14ffd374?usp=3Demail=
 :
PS31, Line 404: a twentieth
              :      * of the initial packet=
 rate and at least one per period
This bit is really just restating the cod=
e in comments=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/=
885c2566_98d7f265?usp=3Demail :
PS31, Line 410:      * saying so in the log=
 on every period would be the flood doing it=2E */
Not sure what this is tr=
ying to say=2E "Don't flood the logs"?

Edit: actually, this comment seems =
to mostly repeat the comment on the quiet flag in the struct=2E Consider re=
moving it completely=2E


File src/openvpn/ssl_pkt=2Eh:

https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1744/comment/34e0a337_a290dab9?usp=3Demail :
PS31,=
 Line 138:      * the caller to work out from its TLVs=2E */
Overly verbose=
=2E States things that are true in general for first packets ("belongs to n=
o session and should not create one")=2E The "e=2Eg=2E a server probe" stil=
l seems to hint at this being a probe packet, while we moved the concept to=
 "the V2 control channel packet"=2E


https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1744/comment/ec64960c_136f2cce?usp=3Demail :
PS31, Line 267:  * not h=
ave=2E It is to a probe reply what tls_reset_standalone() is to a reset=2E
=
This too is about the generic P_CONTROL_V2 layer, so I don't think it shoul=
d be presented as a probe reply function=2E



-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Gerrit=
-Change-Number: 1744
Gerrit-PatchSet: 32
Gerrit-Owner: Lev Stipakov <lstipa=
kov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan=
 Karger <steffan@karger=2Eme>
Gerrit-CC: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention:=
 Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov=
@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attent=
ion: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Thu, =
03 Dec 2026 12:23:36 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--6rN3SEBa1hw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov, Ralf L=
ici, R=C4=83zvan Cojocaru=2E </p>
<p>Steffan Karger has posted comments on =
this change by Lev Stipakov=2E</p><p>Patch set 32:<span style=3D"border-rad=
ius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-col=
or: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1744?usp=3Demail">View Change</a></p><p>7 comments:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0;"><p>Commit Message:</p><ul style=3D"list-style: none; padding: 0;"><l=
i style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;=
"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/e74e69=
23_c06a305c?usp=3Demail">Patch Set #31, Line 36:</a> <code style=3D"font-fa=
mily:monospace,monospace">the handshake would no longer take=2E</code></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
But isn&#39;t the cookie tied to the server clock? While the replay window =
here is about client clock drift=2E</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">In general, I think --hand-window r=
epresents something quite different than the clock skew window we are willi=
ng to accept=2E It doesn&#39;t feel right to tie these together=2E</p></li>=
</ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mudp=2Ec=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/10550adf_f21acae7?usp=3Demail"=
>Patch Set #31, Line 104:</a> <code style=3D"font-family:monospace,monospac=
e">    struct buffer payload =3D alloc_buf_gc(128, &amp;gc);</code></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Why=
 128? Can&#39;t we use some constant value that is enough?</p></li><li styl=
e=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/73479524_210=
07ded?usp=3Demail">Patch Set #31, Line 282:</a> <code style=3D"font-family:=
monospace,monospace">         * know a reply is going out, so probes are ca=
pped like resets */</code></p><p class=3D"blocks" style=3D"white-space: pre=
-wrap; word-wrap: break-word;">I had to read these comments about the rate =
limiter checks multiple times before I could parse what they said=2E Frankl=
y, this reads like &quot;LLM, be concise&quot;-language=2E Can&#39;t we jus=
t be clear about the intent here=2E Maybe something like &quot;Check the st=
ale budget first=2E Refused stale probes should not deplete the main budget=
=2E&quot;? (Or did I still not understand why this is done?)</p></li></ul><=
/li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/multi=2Ec:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/e575cb62_14ffd374?usp=3Demail">Pa=
tch Set #31, Line 404:</a> </p><p><blockquote style=3D"border-left: 1px sol=
id #aaa; margin: 10px 0; padding: 0 10px;"><pre class=3D"blocks" style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;">a twentieth<br>   =
  * of the initial packet rate and at least one per period<br></pre></block=
quote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">This bit is really just restating the code in comments=2E</p></l=
i><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: =
4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/88=
5c2566_98d7f265?usp=3Demail">Patch Set #31, Line 410:</a> <code style=3D"fo=
nt-family:monospace,monospace">     * saying so in the log on every period =
would be the flood doing it=2E */</code></p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">Not sure what this is trying t=
o say=2E &quot;Don&#39;t flood the logs&quot;?</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Edit: actually, this com=
ment seems to mostly repeat the comment on the quiet flag in the struct=2E =
Consider removing it completely=2E</p></li></ul></li><li style=3D"margin: 0=
; padding: 0;"><p>File src/openvpn/ssl_pkt=2Eh:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1744/comment/34e0a337_a290dab9?usp=3Demail">Patch Set #31, Line 138:</a=
> <code style=3D"font-family:monospace,monospace">     * the caller to work=
 out from its TLVs=2E */</code></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Overly verbose=2E States things that ar=
e true in general for first packets (&quot;belongs to no session and should=
 not create one&quot;)=2E The &quot;e=2Eg=2E a server probe&quot; still see=
ms to hint at this being a probe packet, while we moved the concept to &quo=
t;the V2 control channel packet&quot;=2E</p></li><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/ec64960c_136f2cce?usp=3Demail"=
>Patch Set #31, Line 267:</a> <code style=3D"font-family:monospace,monospac=
e"> * not have=2E It is to a probe reply what tls_reset_standalone() is to =
a reset=2E</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">This too is about the generic P_CONTROL_V2 layer, so =
I don&#39;t think it should be presented as a probe reply function=2E</p></=
li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1744?usp=3Demail">change 1744</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d1083=
43d59f0 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1744 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 32 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
alf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &l=
t;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Thu, 03 Dec 2026 12:23:36 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--6rN3SEBa1hw=--


--===============5380867736983666426==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5380867736983666426==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5380867736983666426==--

