Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AF3606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OLLUWjMO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jLJ1Bs33;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QxwI+LU7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aCeEEKs+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ziaEmhl/oGCrOkUIOH2qOsZH83nxM9VIjGzcI6OBs+0=; b=OLLUWjMO/vGF7MrATJNnADXtTK
	GmasyfH6NUiNVCYfYh9s9Lj5XzmuoEzW8IrmanEbmd4mgnED1xl5jUkOG3gmg23A+Xct9+vqIt5Oo
	szI0WzNBXZG67dXdJpuGMg5zii8n8XvAq+GHG/VYv2rVGPoD540YMeQdrCO1hjdtGsVE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfwhw-000000007ay-2t6u;
	Tue, 22 Dec 2026 10:03:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfwhv-000000007Zo-1r9j
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 10:02:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ashxbgMj8ynY5UHPUDJu2BlTwhmv8Dx/s72HEMl3brU=; b=jLJ1Bs33gSfq1lY2R2F1/aOxx8
 F1DBaQvVGptfN47dQ1X+Z6+qqPL9IjTTkkPkooA9tWxoa7cMN0VzkzC0IaY2fQMLFKlMw/rL30vsm
 ikk3LYYeGqlKRL2U+Rv3xoQ5E5PUYbZF/rqDISqsDRWI81f+LHzKr+lreG+cukGd+vH4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ashxbgMj8ynY5UHPUDJu2BlTwhmv8Dx/s72HEMl3brU=; b=QxwI+LU7h+wX7ocN+NOvWSQ4IA
 Ui8OHQjfg1l74dE4miT6ZuPtH4KJweNX0zsCY+xwGBHdrWp3QZfZ8L1mAajo0zCGjJBt8RyYGMKyn
 K4LXqbtt8E49TdDXqiCllepUmXix07lykXz3f4EfJFuuzQ7IlRReOwaCpwQBp4qOzj8U=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfwho-000000006H2-1Zll for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 10:02:55 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so4254145e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 02:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797933766; x=1798538566; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ashxbgMj8ynY5UHPUDJu2BlTwhmv8Dx/s72HEMl3brU=;
 b=aCeEEKs+cxKmOhlN5n+5/lNzA26JuHZKeHfpmCXEwpsl8tHFY4i+A7j9X9TfmkLWgT
 y9I+eEbEUrM+rakku3EwnwDx3ATmV87uZehRwNPL0VaAT1oPrjmIfjnar+x+FmsZp3S4
 AchRvGE/MFCGA7mhzT5jEViWjO43N9g84pW0ImAFckdDA8iiAb2zVRMAdrcQ3C9MOOKC
 OlvEGNtODaRTIy6Ik+5hcJtX4fG9JEx2Mj0fVRbwy7ZbQpP3dPxpo39GFqgiYdn24SRh
 u32vb5WyaY0meBbPeLC+GxpgkltKkcJa3qDPEVhOywDz8nDEANe+c5xdQBllr4AVhZx4
 D1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797933766; x=1798538566;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ashxbgMj8ynY5UHPUDJu2BlTwhmv8Dx/s72HEMl3brU=;
 b=TsOMwoa0WHsWsu4CFvYvJKnHj+h6VPwrTo2zy5TEiOybZbV1s3X3kW3vLHUoFzUgvA
 t9qCI7hEk9f5pmjJW9w4ukIt9/AgXdkJLKMg87vgpOAv8/lVcD2TTbWGIqk7MCSbM8W6
 8XtLKeUTW4VC6TbgJJMCB8NruEPlaVRApgeZhObCzjgWYtbY3kH6cD8R0Ux7T3ixSjfV
 p8WAvEwhJbFCZXu/9Gc1WXPqaTgofAwtL58dKIdoB1esRdoI4bQIyoXlKK6mvE1Uu3d7
 YQsbsMM9RvBv1NCh4MeNkhmh8VSiiekqpeS3CoBpaGFN0FGF9PxEYuxB37JdnoRfOtMp
 vk5g==
X-Forwarded-Encrypted: i=1;
 AL+hErG4sOIXTrMWxCqPj17vqfZ40x1+cEiKnbQwmpwozL9QsvlZXoBAyVnDocFHJfwUxkVyJzCpVo0AwpFtv8MM@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFKFJQErqDYiZFqEt2YFz+RBcP4BAVTlcpNV/98C39uRiVm6Ty/
 Sn3J4dH9TbOyMWUoS7andMqW5ARqcNTsY1OwEMmBbIs2tAtmRDk8xF92lODN+ZtF8Ied4j+JrAo
 OoEeU0yNgkZZMmcdCai1m6btuJxxG5nle8M6UHWWiGVLhaDCFvIkKG4KKldHyKS2zdEcT
X-Gm-Gg: AZFdTZfzVgCpawlnlLfmzYZqpwaU151zz1DYqZYyke1C35GPDn7iMrhDgnIEM7Tbo+Z
 qHaB1aixKYnuNHyhgj8oTlZiEY+upkl+8GvLhUaMg365D5hmCZtZRFsIbaPfL41pIQ9L97WiUiz
 PQ5oZOV6wP9Lm+Lqswy0+XPtOicyrl0N2jykyzdy3qUAmll3S3Domody2aqkN9/jDpkUOp48uUG
 d4ihzbDoWcXz0Oiu3cmlA7Z42aVi9IUK5rx18q7KUjMZhpTHJfgsFR+qBHS8Acp52G8JuKtQckS
 wBuNQLTXokLnD3U3mW9YlIroe2XKUmnrZOZoTxnQ46qB+F0rYPtnoeDN6Ia1AUYA+6ftoCUTtIB
 f0YttdhzL/2Je4c8VvGEQ3h6riLqvFluXCkatCSgHQiBYVPrSdzMBkF5fPikOXCWQl2Kj/SGzRL
 STurF5cshU6gig00foFKkmcisyUUlzzYcE/+BuByNz2r5nBQX31JM6hwEkh0zRNsZwqF2Cn08aI
 rAZotbt0wltcOgbZhYnBySvLmozG+VRWn+TrOOUUfEjF6rpnXJr4tB+ln/hEGUCGeuZDJCnyl7O
 /kDSU93KV2mQdHsuKEkAHAgDmekAX5U9vgjWEsWJ6/vYwhusCrg3Q/7onwnJGNVbk00mZHjSrqz
 kv9FNnE1elzi27WATZv5lu4M6x+vwEud9e5YTbMVJh627VQTL2Rv5lHOQ/+id0lHpNzAii6QgC2
 d83TwXhqZRNmm7N/1mj0xueo+u/UFT109MIWE94w==
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bdcf8c1d01mr29667005e9.16.1797933764324; 
 Tue, 22 Dec 2026 02:02:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm278846345e9.3.2026.12.22.02.02.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:02:44 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 10:02:43 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 577f4781da3e22bb39a475a38f9406f298de4618
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 10:02:43 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b638ad023a69dba10fa7851671b932ee1f7723ad-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfwho-000000006H2-1Zll
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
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
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2023994266692379123=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2023994266692379123==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sFiJxRfugvc="; charset=UTF-8

--sFiJxRfugvc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

Steffa=
n Karger has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail )

Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Code-Review-1

(6 comments=
)

Patchset:

PS5: 
Some last small nits=2E


File src/openvpn/probe_client=
=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/854a4b8c_da7=
bfd43?usp=3Demail :
PS5, Line 75:     bool bind;              /* the connec=
tion socket binds locally */
Nit: consider bind_local, like in ce->bind_loc=
al, to make it more consistent=2E


https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2420/comment/31bddc2a_672ca292?usp=3Demail :
PS5, Line 252:            =
 && (ps->local_port =3D=3D local_port || string_defined_equal(ps->local_por=
t, local_port)))
Use the existing `streqnull()` here? (get_cached_dns_entry=
() uses it for the same thing)


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2420/comment/e4da5bd6_f93d776f?usp=3Demail :
PS5, Line 351:               =
     const struct openvpn_sockaddr *from)
Line wrapping


https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2420/comment/8048d587_2b982810?usp=3Demail :
PS5,=
 Line 543:         /* with several --local, bind like the first */
A client=
 can't have multiple --local statements, right?


File src/openvpn/socket=
=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/b1014221_1c4=
ad9ec?usp=3Demail :
PS5, Line 371:  * binds to, if ce->bind_local is set=2E=
 The server probes bind alike=2E
"The server probes" is slightly confusing,=
 reads like a server probing=2E Maybe just leave it out?

Also, should this=
 not be above the "Initialize link_socket object" comment above? Seems some=
thing different=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2420?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I4dded6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerr=
it-PatchSet: 5
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan =
Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Commen=
t-Date: Tue, 22 Dec 2026 10:02:43 +0000
Gerrit-HasComments: Yes
Gerrit-Has-=
Labels: Yes

--sFiJxRfugvc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>Steffan Karger =
has posted comments on this change by Lev Stipakov=2E</p><p>Patch set 5:<sp=
an style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; paddi=
ng: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a=
></p><p>6 comments:</p><ul style=3D"list-style: none; padding: 0;"><li styl=
e=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none;=
 padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"mar=
gin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
0?tab=3Dcomments&amp;usp=3Demail">Patch Set #5:</a> </p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">Some last small ni=
ts=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/op=
envpn/probe_client=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;">=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/854a4b8c=
_da7bfd43?usp=3Demail">Patch Set #5, Line 75:</a> <code style=3D"font-famil=
y:monospace,monospace">    bool bind;              /* the connection socket=
 binds locally */</code></p><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">Nit: consider bind_local, like in ce-&gt;bind_=
local, to make it more consistent=2E</p></li><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/31bddc2a_672ca292?usp=3Demail">Pa=
tch Set #5, Line 252:</a> <code style=3D"font-family:monospace,monospace"> =
           &amp;&amp; (ps-&gt;local_port =3D=3D local_port || string_define=
d_equal(ps-&gt;local_port, local_port)))</code></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Use the existing `streq=
null()` here? (get_cached_dns_entry() uses it for the same thing)</p></li><=
li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px=
;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/e4da5=
bd6_f93d776f?usp=3Demail">Patch Set #5, Line 351:</a> <code style=3D"font-f=
amily:monospace,monospace">                   const struct openvpn_sockaddr=
 *from)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">Line wrapping</p></li><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2420/comment/8048d587_2b982810?usp=3Demail">Patch S=
et #5, Line 543:</a> <code style=3D"font-family:monospace,monospace">      =
  /* with several --local, bind like the first */</code></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">A client can&#=
39;t have multiple --local statements, right?</p></li></ul></li><li style=
=3D"margin: 0; padding: 0;"><p>File src/openvpn/socket=2Eh:</p><ul style=3D=
"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px=
;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2420/comment/b1014221_1c4ad9ec?usp=3Demail">Patch Set #5, Li=
ne 371:</a> <code style=3D"font-family:monospace,monospace"> * binds to, if=
 ce-&gt;bind_local is set=2E The server probes bind alike=2E</code></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">&qu=
ot;The server probes&quot; is slightly confusing, reads like a server probi=
ng=2E Maybe just leave it out?</p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Also, should this not be above the &quot=
;Initialize link_socket object&quot; comment above? Seems something differe=
nt=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d71=
abb399e7ee4b69a959c </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2420 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipa=
kov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 10:02:43 +0000 =
</div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div sty=
le=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--sFiJxRfugvc=--


--===============2023994266692379123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2023994266692379123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2023994266692379123==--

