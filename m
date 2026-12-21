Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754AA606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KriLRc6M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dvc+U5FE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ew7lC5lx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Zy9opt+w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ieDOUBUoh/TYzHk3h2G9VVOS07RwagzKmEvsVyIffew=; b=KriLRc6M56CsmpdvNDmt+QjVA2
	wD/evN3g6HR49zO7wJzORv+CgufSkbw5pEXjnXBgecWG6qm8mPvc0x1TAomtDLByUTjqYr2aspPHY
	Idg8LJlpjKKA7Ku7VEGC94uPup5AnWU7sYh3Wq58LD+hsFXPqQ3dO6ukkj6kJIO8n7gI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfdMk-0000000057q-2pxA;
	Mon, 21 Dec 2026 13:23:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfdMj-0000000057j-1StP
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:23:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A2yiq0Z03nE6QuTqK2xjy0rHYDNw/Tq+FOWLJFFZgPo=; b=dvc+U5FELEWJmo/+ifdbAbr200
 Woi8nstbaA+/Eyoc7pVAynaavAvJPysPibG8z3mvU5VpLB2il1kJlO5be4yuwDV2uU1B+eMOucLbD
 242XfEOGLr2xmGRqVZeksBmQcfqHS4Y3pq9e0Eg3zINHbu/ywEYdfZW5jXCVd/TUkEus=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A2yiq0Z03nE6QuTqK2xjy0rHYDNw/Tq+FOWLJFFZgPo=; b=Ew7lC5lxMO7D95aDuSgnGxvaIl
 bM2F6gRSvgMNy1KVGuIgzAFI2ZDXdZqOzY93CDF0IcYVuEY6LnKR1L3h156cvgl1qrp+XfpOc/gce
 EVMXMMLUa9cAJDllOGYSuxAmlbv6iGT4tQ2nGuiAAPqbdnNQAf7OhMTsblMiTLv6aGNY=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfdMh-00000000343-3QXg for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:23:49 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ee4098b973so1475595f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 05:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797859421; x=1798464221; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=A2yiq0Z03nE6QuTqK2xjy0rHYDNw/Tq+FOWLJFFZgPo=;
 b=Zy9opt+wA6WT3SU0cMu5t5IBQfTifsO3yszYev/lGBktVk6h9+DOkXm9mD+R8u2PSW
 SNu+S5m4Y4jHJfSKmAt6LPcn/OxOb8X83JOCm+7mNJIlRttEEb5cgemuALbx7z0ZGap5
 0mq3pRaSBHTvHLqEHItiFLkqRTFboJaVaOPXC6vOn2MPald4zAD66ANYAlStVVYZuT3E
 E4IpPsPAuwyz8FszYOGc4PJJfIikRN3ngD5r5ZjDk+4a5Fbqq+eZ0J2y7QeD4DFYhrwV
 lQZRi024+JNxVo1FUhNqY7nIg12ijvbDWsXvkWyNgrpk3FloY4qMwcSQJUi1ntcEGJOt
 VZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797859421; x=1798464221;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=A2yiq0Z03nE6QuTqK2xjy0rHYDNw/Tq+FOWLJFFZgPo=;
 b=Lfvcz55FmY96dDp1IrSOg4zxP6hVtuE2VjdBcVW6xsqS5C7/TkC8CjnGyBsgAdfoXo
 q7OLOGQRusUi9wuZBJbzEq4RkuYANNLFNnLNdsLx54u24VfKW5nKv5HV6SJTrKZ5q1AM
 GaY+/+99geG8pun9REp9kLXB619/WWGYwHAdJfYNdYS92FmYVtlzfxqUnCS3zomxT3dC
 xbsL8eCE9B9z1POOwnzsNRWl+4QOQluTDiTPGMvMRJ/IT7aaO1vUlPHKYc7hBgAUosCp
 q5Kq9G1X60VdKtClIMiuNGeWGxVioyTS54ZPH45HXi6glbJa5f8PQLaQKX8VTf9BU4Jo
 Q0Eg==
X-Forwarded-Encrypted: i=1;
 AL+hErGFHuqLcedGZNhjizCrjMvlC/gWBZi2chdWrrhz3d2LK7xo6idqHl7Wk/LXDqAbPSqHZImLeJmpMq/lQntv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHs8JUkjOTIBAVVtOYFfWQjxOSmDrf/LpdMImOKZAJwzG+wyzoP
 683FBMy1axFGLSn8TwQJP3JU1Q3ZaGZXiNIR62W3Kr8Z7lPo8nu3NzPGKVL11jOWf5u0arokIEt
 ioVPDBdHYfhQVF+BW0FzNLE15aiJSVCe3N+u7/LX2UAJEPAF/GRscrc6u0QxRm0j6vjYSA3ZVzk
 tvq72oEg==
X-Gm-Gg: AZFdTZdJv3CqUNDouMi5pb+YuyV8nDzjILGd3j1PdTEevqQI5pyHibtn7rEbbA5Rfl7
 MXmvA1zvBOOOTRcbhCCPvygOBAxeQYFJ7sffZZgPs81SMxaKaCa38elUhpEgOEgm4l03x+HyGEB
 1PSrPWvBqS7p6mjw8gZizQoCr1asNtAaq0ImDULwoHFL6kjhOlbDWAjHVLlJ5CEIDwUD8CAORES
 0n5CuHRbPYi2//QFUTdGEmAkZOLzhG6YfDXvt+lVxiLPFePgohfpv0QkK0/xUFqfQ6tjRygyZvm
 G3W19/5YCuWPuWkFHSvEmxH3f6dNXykVij6gq2lS4kFXCMY4gAhzG6gn6PQX7dFIqcECD9mq5FZ
 kDlSJT835uaxoCfhEIawGhb09QMU9J1/C0hBS2Yiy1cSKZwfv7e3F9wtHK9+yhl/NQiwRZAwZW1
 HGn+4NTww7gX/nsaz20xceUCotTDUIZx2MuCjadIZsTyAg3wWaRKVw/LQ9H1xEfzmFy4PDZszzn
 eUHpJqMukkIMtYQBVMNNhNcTMu3GxK0Fl2XzLZ+cxOv7eRIa+tPY4XPqQea0RDcfHG0scJkzUqB
 5GVYqWCeTs0dDJ9/U/wdE8nKJCpHwitGq4E1KZIKUZQteq2woSa/Pe94OcAiU7IU2SKoipiljS3
 fC0mMsp6XezhJ8eZfr4FDXLFPYila//3aOo9xhgHysLkZqTgxB6qJy4G937xYwRcqhkr3cJ0Yv9
 PgNyGfVp5vWzxaGQh0/Fazxb0C//OtOEy2GFznMg==
X-Received: by 2002:a5d:5f01:0:b0:4a6:4687:2cec with SMTP id
 ffacd0b85a97d-4eef3694c38mr10416470f8f.5.1797859420834; 
 Mon, 21 Dec 2026 05:23:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm4242337f8f.31.2026.12.21.05.23.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:23:40 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 13:23:38 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 40
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: e8f1f1ea1fa382f60ba5e521277e845d5ee921b3
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 13:23:38 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <42b398d7a4b5e848ae7e9d32db816406de30fddb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfdMh-00000000343-3QXg
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5853770754211176845=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5853770754211176845==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9SPbdEnv21A="; charset=UTF-8

--9SPbdEnv21A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 40: Code-Re=
view-1

(11 comments)

Patchset:

PS40: 
Much better! Some more nits=2E


F=
ile doc/man-sections/client-options=2Erst:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1747/comment/4505f243_8bbd6888?usp=3Demail :
PS39, Line 614:   =
their configured order=2E
> Does this change with future patch sets? The RF=
C text doesn't say how to handle this case=2E [=E2=80=A6]
I think we all ag=
ree this is a good plan and needs to go into the RFC=2E


File doc/man-sect=
ions/client-options=2Erst:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
/comment/49c5a49a_5affe82c?usp=3Demail :
PS40, Line 629:   first connection=
 with a configuration: reconnects and SIGUSR1 restarts
I think "before the =
first connection with a configuration" is a bit cryptic=2E Maybe "Probing r=
uns once per configuration, before its first connection: [=2E=2E]"?


File =
src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/com=
ment/14139781_c6949408?usp=3Demail :
PS40, Line 201:  */
Nit: doxygen missi=
ng @return=2E


File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1747/comment/212dfc54_c24e10a3?usp=3Demail :
PS39, Line=
 273:             && addr_port_match(from, &targets[j]=2Edest))
> I'd keep =
it=2E [=E2=80=A6]
Acknowledged


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1747/comment/5c641777_014f98c0?usp=3Demail :
PS39, Line 488:             c=
ontinue;
> Done
Sorry, commented on the wrong D_LOW (see below)=2E This one=
 is fine at D_LOW, because openvpn_getaddrinfo already logs at verb 1=2E


=
File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1747/comment/8964ebf6_6e41a1b5?usp=3Demail :
PS40, Line 105:  * was rai=
sed, for probe_timer_resolution_end()=2E */
Line wrapping


https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/6ac05681_8cfbcb9f?usp=3Demail :
P=
S40, Line 213: probe_add(struct probe_run *run, const struct sockaddr *addr=
, socklen_t addrlen)
Consider having this return a struct probe *, with NUL=
L when the wave is full=2E I think it feels more natural and the callers wo=
uld become a bit simpler=2E

(Similar for probe_socket_for() in "Bind probe=
 sockets like the connection socket")


https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1747/comment/27331946_ecd16a79?usp=3Demail :
PS40, Line 424:       =
      }
Nice! This became a lot easier to read=2E


https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1747/comment/b0ce8979_3aa08a63?usp=3Demail :
PS40, Line=
 510:         const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ON=
CE | GETADDR_DATAGRAM;
You ignore --remote-random-hostname (GETADDR_RANDOMI=
ZE) here, should we maybe disable probing when --remote-random-hostname is =
used?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/7d34b99e_91=
4dc171?usp=3Demail :
PS40, Line 553:         msg(D_LOW, "server-probe: noth=
ing to probe; using configured order");
Ah, I'm sorry, I meant to comment o=
n this D_LOW, not the one above=2E The other one actually makes sense at D_=
LOW (see above)=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1747?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerr=
it-PatchSet: 40
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Li=
ci <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=
=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Sti=
pakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 21 Dec 2026 13:23:38 +0000
Gerrit-=
HasComments: Yes
Gerrit-Has-Labels: Yes
Comment-In-Reply-To: Lev Stipakov <=
lstipakov@gmail=2Ecom>
Comment-In-Reply-To: Steffan Karger <steffan@karger=
=2Eme>

--9SPbdEnv21A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 40:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vi=
ew Change</a></p><p>11 comments:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1747?tab=3Dcomments&amp;usp=3Demail">Patch Set #40:</a> </p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Much=
 better! Some more nits=2E</p></li></ul></li><li style=3D"margin: 0; paddin=
g: 0;"><p>File doc/man-sections/client-options=2Erst:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1747/comment/4505f243_8bbd6888?usp=3Demail">Patch Set #39, Line 61=
4:</a> <code style=3D"font-family:monospace,monospace">  their configured o=
rder=2E</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; marg=
in: 10px 0; padding: 0 10px;">Does this change with future patch sets? The =
RFC text doesn&#39;t say how to handle this case=2E [=E2=80=A6]</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">I think we all agree this is a good plan and needs to go into the RFC=
=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File doc/man-=
sections/client-options=2Erst:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/4=
9c5a49a_5affe82c?usp=3Demail">Patch Set #40, Line 629:</a> <code style=3D"f=
ont-family:monospace,monospace">  first connection with a configuration: re=
connects and SIGUSR1 restarts</code></p><p class=3D"blocks" style=3D"white-=
space: pre-wrap; word-wrap: break-word;">I think &quot;before the first con=
nection with a configuration&quot; is a bit cryptic=2E Maybe &quot;Probing =
runs once per configuration, before its first connection: [=2E=2E]&quot;?</=
p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/p=
robe=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/14139781_c6949408?usp=
=3Demail">Patch Set #40, Line 201:</a> <code style=3D"font-family:monospace=
,monospace"> */</code></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">Nit: doxygen missing @return=2E</p></li></ul></l=
i><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe_client=2Ec=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/212dfc54_c24e10a3?usp=3Demail"=
>Patch Set #39, Line 273:</a> <code style=3D"font-family:monospace,monospac=
e">            &amp;&amp; addr_port_match(from, &amp;targets[j]=2Edest))</c=
ode></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0=
; padding: 0 10px;">I&#39;d keep it=2E [=E2=80=A6]</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Acknowl=
edged</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"mar=
gin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
7/comment/5c641777_014f98c0?usp=3Demail">Patch Set #39, Line 488:</a> <code=
 style=3D"font-family:monospace,monospace">            continue;</code></p>=
<p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; paddin=
g: 0 10px;">Done</blockquote></p><p class=3D"blocks" style=3D"white-space: =
pre-wrap; word-wrap: break-word;">Sorry, commented on the wrong D_LOW (see =
below)=2E This one is fine at D_LOW, because openvpn_getaddrinfo already lo=
gs at verb 1=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>F=
ile src/openvpn/probe_client=2Ec:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/8964ebf6_6e41a1b5?usp=3Demail">Patch Set #40, Line 105:</a> <code style=
=3D"font-family:monospace,monospace"> * was raised, for probe_timer_resolut=
ion_end()=2E */</code></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">Line wrapping</p></li><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/6ac05681_8cfbcb9f?usp=3Demail"=
>Patch Set #40, Line 213:</a> <code style=3D"font-family:monospace,monospac=
e">probe_add(struct probe_run *run, const struct sockaddr *addr, socklen_t =
addrlen)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word=
-wrap: break-word;">Consider having this return a struct probe *, with NULL=
 when the wave is full=2E I think it feels more natural and the callers wou=
ld become a bit simpler=2E</p><p class=3D"blocks" style=3D"white-space: pre=
-wrap; word-wrap: break-word;">(Similar for probe_socket_for() in &quot;Bin=
d probe sockets like the connection socket&quot;)</p></li><li style=3D"marg=
in: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/27331946_ecd16a79?usp=
=3Demail">Patch Set #40, Line 424:</a> <code style=3D"font-family:monospace=
,monospace">            }</code></p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">Nice! This became a lot easier to read=
=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/=
comment/b0ce8979_3aa08a63?usp=3Demail">Patch Set #40, Line 510:</a> <code s=
tyle=3D"font-family:monospace,monospace">        const unsigned int flags =
=3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</code></p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">You i=
gnore --remote-random-hostname (GETADDR_RANDOMIZE) here, should we maybe di=
sable probing when --remote-random-hostname is used?</p></li><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/7d34b99e_914dc171?=
usp=3Demail">Patch Set #40, Line 553:</a> <code style=3D"font-family:monosp=
ace,monospace">        msg(D_LOW, &quot;server-probe: nothing to probe; usi=
ng configured order&quot;);</code></p><p class=3D"blocks" style=3D"white-sp=
ace: pre-wrap; word-wrap: break-word;">Ah, I&#39;m sorry, I meant to commen=
t on this D_LOW, not the one above=2E The other one actually makes sense at=
 D_LOW (see above)=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9=
e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 40 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karg=
er=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Mon, 21 Dec 2026 13:23:38 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Ge=
rrit-Has-Labels: Yes </div>
<div style=3D"display:none"> Comment-In-Reply-T=
o: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </di=
v>

</body></html>
--9SPbdEnv21A=--


--===============5853770754211176845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5853770754211176845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5853770754211176845==--

