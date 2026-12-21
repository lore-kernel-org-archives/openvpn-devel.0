Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21E1606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=g4pBeT/Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d9OcoSGO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J1a5PGlA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fZwBcTLn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=emNRqL47wo7L8ZopPrsCdzRIC08r0+C4HeY8pjeF3EY=; b=g4pBeT/ZdAjkDaS41UOOf7+BrG
	jFvhbW8s5jpk1tL284thk6KcNW9xcBMzaW1wjnM4vzH0MXkBhexX9t9wVSEt7Eor31I0A5vYyDdG1
	/epH6HKmkkmif0FP6zkEgbyQ1NOxA/4o4c/QSU00OzfwSCX2F+wO0vD3GyblSTSXWD3Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfjG6-000000000dd-0RMf;
	Mon, 21 Dec 2026 19:41:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfjG4-000000000dW-3cBd
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:41:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/2Tf3p15HOKKmSgT9U6Owagnf7ryIKHVaEvhvm63nzw=; b=d9OcoSGO6aS8zKOzZTWwK3pGjB
 XS6pJqRfwrxvHe/tToYFN4jwoiIlbaNiRB7nh2QvaW2bZqofwf7mutyWHp3Xckmxrd0Qgl3HH9DMp
 4/rruL5KihWRMpdBWn1f0GAcpJRq3cPeUGaU1/y0xs9hZUQmlS7dTFbzVDbeu4C/l4MI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/2Tf3p15HOKKmSgT9U6Owagnf7ryIKHVaEvhvm63nzw=; b=J1a5PGlAMMApFaEBBivTJMqSpl
 zMnkuUUTgCKiONkIKQlHydSeMUpwJhxOP/DFHFU3evwb6JDR3ZOjt0LsUz1uH8ADqn3rN/z99Yj5j
 hVBBfmTwcPXTxJpuL1Z/EabeSE17vRc5+tfMFo+UL2LauHPm1yRef+Y7mutczMcnr1Mo=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfjG0-000000005Al-3Q5w for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:41:20 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1641f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 11:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797882070; x=1798486870; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/2Tf3p15HOKKmSgT9U6Owagnf7ryIKHVaEvhvm63nzw=;
 b=fZwBcTLnwtlb2Z+WYtlQivl+w5YLOF4LDqsUwNcVDnxvTIWhru1m8bfIGGIZPdhWde
 IyOn/CEaRMKtJsxpydFkUcHncw7e6Rc0ye8azZVweORlkReYYjmYvgAec+7RD+Xo7Yql
 Zy6ehkbBHNiRgkMr4m/Uqsqe6Sm22abT9MvOw2JrO5x4s4Y/KqnGorADzeIm//hlLd4x
 fHOZR7mztEueCsCNtUEyhztDi3Lgr9ZbPJ6tI7XS3qsk4xCUCAH6AAvqZBFTJtIRjmL9
 ad73oVHjbzY2C7XtWC3BvqH/vDPsmDqMbql6DwXhNHI4RAc+7nd9vAQYv9AaU20Xibma
 UNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797882070; x=1798486870;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/2Tf3p15HOKKmSgT9U6Owagnf7ryIKHVaEvhvm63nzw=;
 b=rwf8IrsqVx7NWB7mI4NQiQfu95AST2vBb6mPAfaNdwyBvMK4RpeuxAHofTJNRF4bC1
 S5AdpydPpkJzoeG+Esok3fhkEM6KTRhu0GC1XDBF72GPpumafKDCSlUNbn1GqhR5HxGH
 KcMTDUeLtUI8tVJefm9RxtcZVDhko6OKqQK9bh00Wm++WwGih1YwfIgOQj9Yb3yQ50C5
 m0eWvFyMB1dDzw5cKLbvDp9Hk2GwWha0KBYReDexSyTVoPlxnd9kXNHnEJzYka3LoQZS
 JmsDEgjs9pAH3jUrJzSLHaTFHrXB8eIzuwDVcAD/swsJ6D9S3pupC8kZBhigkn6Q9mAS
 gQ8A==
X-Forwarded-Encrypted: i=1;
 AL+hErGZS5sC2nlGPgyp0Ran5b4IsdVlUskZObr52IWSAH6wKwrAHgXUFzlGY3Vr51Vve4G/bfWXz3pV1ByTtwQ4@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHCx7ylbEjbs8tDrThwg0W26JujaoekOPQ6ALkkmDLi0dhqdixJ
 by5MtWySmhqcSvo50Vc5h3Evt1BQr0WRoOA4Mz0GHHS68b/4U7npznsbpPQbH+MXhVkUsEJNO9e
 HhzoC9ObSbLSxHdt/dq7zajW0Yw56JHbPZTGvGxa1pb6RsoE7LXks2GmWjEroJTcLfKoO
X-Gm-Gg: AZFdTZciJzp0Kv5SCkVoFn5uY07EVxJC6pT7AjJamZ8+RI1/9SMtD5qwS9Hf0u35JAy
 inHV/lO4kqSFDkkZs+OLEoJwxTrQRZ1bvgwnPKFXW5zLNfvxmWI+G9CGpKB6jhg2AkUfWHcZH0K
 9Ntz1eDXLcRM5Lm0D2Z3bQLq8wIIm/Jxouw/kzFLvK69uFYz3Ylbn0iDukHsscoUr6BMLjZvIrI
 f5OgG53RcXaoGbgUvmOs0K2UZXodHxMW4FpjfY8CNqY2NjRitEC7kG/OhRqjC9QAnze7aFNDD08
 1IwwARdGGfN1mYf/CIvTdQJ0yj+y3ZnX4qfmJkl+/A9dfDZMVCLE40v8NeXce/P8iFo9TGqMTm1
 PGveGlH1nGuDlZAb+jydJVR29ZW+SXsUzWnChWyeUXvGIZv7zKciQGqcQQkQ7bjM7sFFzbYBPuD
 pYYjD7He8RsEZHtl2PU7Oa7fen3FneA/pF0RCrJo0vJPdzEmD2b8WnZOMydomwqPpS5bi71mJJ/
 Zpip/NFZBh2lD5zBFBlNzzqCKtJgCeGYOgQbcON8laIy+ynrkBicu8vV3W2QTpinFyi2DlUYbzJ
 DX3gO+8KE3NAvc5AEHRPLa0izKMylY/oFMWWvgKGLgF6x9b0m+DQQuzGGQX18HjS/ijwrFyaDG7
 XIaJpCcjltYYYqTJVdU+WvTXomlffSSIAmHvigJybX6TEu5kxkj3aQFYBrdNAM20uCS88WDYCMA
 5RyFSMn5ho+PU26vtHXgZaH757ZfBcboSbi2LXDg==
X-Received: by 2002:a05:600c:5007:b0:4bd:c57c:ed15 with SMTP id
 5b1f17b1804b1-4bdc57cee9dmr54393485e9.14.1797882070032; 
 Mon, 21 Dec 2026 11:41:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc9667de5sm37481105e9.3.2026.12.21.11.41.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:41:09 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 19:41:08 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 577f4781da3e22bb39a475a38f9406f298de4618
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 19:41:08 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a1c2d2f5871e96fea0d6bac90e8b826297e5c070-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfjG0-000000005Al-3Q5w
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0495621519552456951=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0495621519552456951==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BG069TVNrQY="; charset=UTF-8

--BG069TVNrQY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Lev =
Stipakov has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail )

Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5:

(8 comments)

Commit Mess=
age:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/185ed3b9_b6d2=
dd2d?usp=3Demail :
PS3, Line 17: are closed before the connection socket bi=
nds=2E
> Yes, a late reply on the connection socket gets logged as a TLS Er=
ror=2E [=E2=80=A6]
Done


File src/openvpn/probe_client=2Ec:

https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/0559fab4_0e0d3f61?usp=3Demail :
=
PS3, Line 74:     int sock;            /* index into probe_run::socks */
> =
Agreed, I'll rework it into one probe struct that the entries point to=2E
D=
one


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/86d0d2c9_95c8=
3aed?usp=3Demail :
PS3, Line 198:  * needed=2E Takes ownership of bind_addr=
=2E */
> Not really resturns a socket, but an index=2E
Done


https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/f62da1cc_600ad2a5?usp=3Demail :
=
PS3, Line 203:     const char *local_host =3D ce->bind_local ? ce->local_li=
st->array[0]->local : NULL;
> Can't the caller pass local_host instead of c=
e? It already does the same lookup=2E
Done


https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2420/comment/367d2c77_d42a57a8?usp=3Demail :
PS3, Line 247:   =
              ps->bind ? np(ps->local_port) : "");
> Nit: this is really ha=
rd to read=2E [=E2=80=A6]
Done, split into bound and unbound=2E


https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/f6cb29f2_85f7a353?usp=3Demai=
l :
PS3, Line 401:         /* An address several entries resolve to, from t=
he same socket, is
> _and port_
Done


https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2420/comment/7419ec6e_f237aae3?usp=3Demail :
PS3, Line 512:         =
/* Bind as the connection socket will (see link_socket_init_phase1()),
> Ag=
reed, I'll move it into a helper in socket=2Ec that both use=2E
Done


http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/e781c161_c58d8fd1?usp=
=3Demail :
PS3, Line 536: 
> If the above remark doesn't already reduce thi=
s section enough: this function is becoming larger and [=E2=80=A6]
Done, sp=
lit into probe_any_wrapped(), probe_resolve_remote() and probe_collect_resu=
lts()=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
420?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comme=
nt
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a=
840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSe=
t: 5
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <st=
effan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-At=
tention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon=
, 21 Dec 2026 19:41:08 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
=
Comment-In-Reply-To: Lev Stipakov <lstipakov@gmail=2Ecom>
Comment-In-Reply-=
To: Steffan Karger <steffan@karger=2Eme>

--BG069TVNrQY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Lev Stipakov =
has posted comments on this change by Lev Stipakov=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p=
><p>8 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: non=
e; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"m=
argin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
420/comment/185ed3b9_b6d2dd2d?usp=3Demail">Patch Set #3, Line 17:</a> <code=
 style=3D"font-family:monospace,monospace">are closed before the connection=
 socket binds=2E</code></p><p><blockquote style=3D"border-left: 1px solid #=
aaa; margin: 10px 0; padding: 0 10px;">Yes, a late reply on the connection =
socket gets logged as a TLS Error=2E [=E2=80=A6]</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p=
></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/pr=
obe_client=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/0559fab4_0e0d3f=
61?usp=3Demail">Patch Set #3, Line 74:</a> <code style=3D"font-family:monos=
pace,monospace">    int sock;            /* index into probe_run::socks */<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">Agreed, I&#39;ll rework it into one probe struct that=
 the entries point to=2E</blockquote></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/86d0d2c9_95c83aed?usp=3D=
email">Patch Set #3, Line 198:</a> <code style=3D"font-family:monospace,mon=
ospace"> * needed=2E Takes ownership of bind_addr=2E */</code></p><p><block=
quote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px=
;">Not really resturns a socket, but an index=2E</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p=
></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/commen=
t/f62da1cc_600ad2a5?usp=3Demail">Patch Set #3, Line 203:</a> <code style=3D=
"font-family:monospace,monospace">    const char *local_host =3D ce-&gt;bin=
d_local ? ce-&gt;local_list-&gt;array[0]-&gt;local : NULL;</code></p><p><bl=
ockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 1=
0px;">Can&#39;t the caller pass local_host instead of ce? It already does t=
he same lookup=2E</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"margin: 0; pad=
ding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/367d2c77_d42a57a8?usp=3Demail">=
Patch Set #3, Line 247:</a> <code style=3D"font-family:monospace,monospace"=
>                ps-&gt;bind ? np(ps-&gt;local_port) : &quot;&quot;);</code=
></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; p=
adding: 0 10px;">Nit: this is really hard to read=2E [=E2=80=A6]</blockquot=
e></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-=
word;">Done, split into bound and unbound=2E</p></li><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/f6cb29f2_85f7a353?usp=3Dem=
ail">Patch Set #3, Line 401:</a> <code style=3D"font-family:monospace,monos=
pace">        /* An address several entries resolve to, from the same socke=
t, is</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin=
: 10px 0; padding: 0 10px;">_and port_</blockquote></p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li st=
yle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/7419ec6e_f=
237aae3?usp=3Demail">Patch Set #3, Line 512:</a> <code style=3D"font-family=
:monospace,monospace">        /* Bind as the connection socket will (see li=
nk_socket_init_phase1()),</code></p><p><blockquote style=3D"border-left: 1p=
x solid #aaa; margin: 10px 0; padding: 0 10px;">Agreed, I&#39;ll move it in=
to a helper in socket=2Ec that both use=2E</blockquote></p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><l=
i style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;=
"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/e781c1=
61_c58d8fd1?usp=3Demail">Patch Set #3, Line 536:</a> <code style=3D"font-fa=
mily:monospace,monospace"></code></p><p><blockquote style=3D"border-left: 1=
px solid #aaa; margin: 10px 0; padding: 0 10px;">If the above remark doesn&=
#39;t already reduce this section enough: this function is becoming larger =
and [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">Done, split into probe_any_wrapped(), prob=
e_resolve_remote() and probe_collect_results()=2E</p></li></ul></li></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?=
usp=3Demail">change 2420</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2420 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;ste=
ffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Mon, 21 Dec 2026 19:41:08 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Com=
ment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

</body=
></html>
--BG069TVNrQY=--


--===============0495621519552456951==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0495621519552456951==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0495621519552456951==--

