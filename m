Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE58606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gnZRd97B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JPsxSgI2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GR9Fo1fA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MOceJnty
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9smA9Y9HKoU7o17tiM8vu1LnDyOk57q99XDgDGMLZcg=; b=gnZRd97BuJ6mdkwK2TSsDGreU9
	WM3nqXr95ye1KGJVThb6IO1S7aV4eGvyE913s9mtU4yU88MRHQw9n4gqOihAliBLsawZ2XbR1CoMX
	86c1DdoHcTh58+RExGwYJRRn7e45FCNBjFwAkcpC7qK6MM8CWAwxAzu0PBYLVNf7uumE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1m0-000000005hb-1HVU;
	Tue, 22 Dec 2026 15:27:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1ly-000000005hU-44Db
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:27:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7tm3FI4ywfBMdHtLcYXucsyo7/HqPnzt7nSOMySCiLY=; b=JPsxSgI2OgXeUyIsiGlUGT5x+s
 JssFYVjyUnD9etvaH9fVNxScvqobQTP5lngeg21XVF2ijsVVG2t84TJ61z5oy4ArGviRN4VV3aGLb
 9I8q908KaMfgWQnusq3PCWZWN/VRp08b/mwalSPY0mYU6OfYejT/fQTBo6Qb/5MWehiY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7tm3FI4ywfBMdHtLcYXucsyo7/HqPnzt7nSOMySCiLY=; b=GR9Fo1fAxS2K0rWCmcLj3bjBfs
 YKR3r6pejl+ftOshI7JUnEtNMJC4V3zeBSE3p9pylTpJk2xelIi+Xxbb3QZlNRFc4ZqpVOs7ZF/w0
 tjbR5HvSC38/NCHQGXAU5X2+Eb9Br9PiURSFWyFS5AL+AQV6fpVSNwHNoy86GvweqvW4=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1lx-0000000064E-1WsG for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:27:30 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so8819825e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 07:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797953243; x=1798558043; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7tm3FI4ywfBMdHtLcYXucsyo7/HqPnzt7nSOMySCiLY=;
 b=MOceJnty39BZvF0j842vqI4KPOq4XUeXHxldjURKLWmWKaQaV8tAnpINhcZyCDNKpD
 rFBNHzi4jEUR8K8Q3VjL0VMxbA6LSSF51drkY9Ym32lKobdv2I6/lB0ESfWbqPgWBQpQ
 6sFOMitJ7kv5LuT+ZU7ACeiPnjD4HnB3Blg8slYbICY/t4+vBZ1f+Am+5j40DHjwFW2v
 +rmONTtunOk6hDxUXso/zJAR44kkIJmXZpGQrXy1I+eiB/btogXoz5268qUuehMvlzEr
 iGQHa84wZJYOnpoyuzQXgSBH9BYHXexosW6bAatCRBVqTqEN4tHxQQ7RWdz3m07SgqCi
 rEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797953243; x=1798558043;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7tm3FI4ywfBMdHtLcYXucsyo7/HqPnzt7nSOMySCiLY=;
 b=EFcW0o9H035y5BintA1lfo18CE5L4au8QwBWx91yA1+LiYBhNJ4SxD7NR9jgVck1Mu
 3/OAG/eAdNmaPsxX0qqeKYPqzXvavOU1XfQuOBawQKIC6ByvxBhZqirqwN2Grey6FzCh
 Q8ai+wRfhhzAdGPxzLrypyqC4/iD5F27D9lRPJoMtiAh5JspUJgVnid3bCj9tT3rqE7I
 gS3mP68qkxvePAg1DIj9ddUyL9ITSEf0UtVg3vZuNSasoitoVxgYmMGQCZySYPnx4jZx
 eyN7jiPVHUvzkaIOL5E/MK76C6Ee4CKWPFQ5frHaZsrQ+UOviGZrsiln/Ym1DZSOQAgo
 IoWw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5PWf4KBMsLiGIBKLzil0Tuoboxsul/OHdV1w4hjE1DofJHB99DzGSInogZJOzD3cTaGPlrDRadMMk64Z8@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHikxu9pCqtE2PsEjPSbqhrpQR3fDzgVYTmj92/eIfm/BDck1pb
 9bWaqgu6zVZNaGTlkasoObX8d7pKNjKTpKAyo198CVpWCn24TRGEqK4Cbx0ioQ0vYEMvsepUdL2
 NfAy4b5O8qQhhOKaipatP9xBmeyPRbedNIAg9aAKrRRNWxJAmuzILnH8YDCAGwbiP2tv+fviadb
 oUYhXWow==
X-Gm-Gg: AZFdTZfiCf6V/XN7/13Ti+8PtIGDoWKAid3EVOXCMtsUeQyr2exfYp8UFQlZ4Y26LJ3
 KwqtIDrbqZInHMwE5l27H/D7/56C6ButZrtEOqecbvBkS1tZJQWPXWUxNO3A+pTM1wl21cFFaay
 HJYTAq+lQjyIrGDHy7QSiWkU6jpCffHtptwF+uCos+oxbYqCeLxYrPEbRItXLuQ7H1+ukVqDpaQ
 2tc/dIqIDkJ3SDXpHfdUqH16VoL8W+Dio4GrcrEu8I8OXmNwzyUhU4ZicgY+ZdEgSy1+GhgpKpz
 DMLxQOwFZhAhHdMPIHAanduuK6ujY+nRlANu/lZ1Awr0MI60do0OYhN5pL+PU3RmVaucbrw5ILJ
 73hLDkt48ANeWqkvLneOmKJl9yrFK0dMvpEKri88ZU+qnh6AyM+5KCuNcNR0TFBdG6wNAuZkdWr
 8+f5SMlpU7nNDTtUznennMGPrEqnEBgfM1lxULpoAUX5GMdgbh/+yx89gVaJ7tjN2cV5d7Nmh5L
 SGXeuJNDBrpnsXOYPAYa3PA9JQ7cVc5wKxitt8M34x5k1N6Myr7pgRkkmUDKp/fkef4Sw12YtVo
 9K8rziTb+PXE/P9fNUHDRc4Pt7Typ3OzHo/RnDAl3k897dNA0VMkLiXbvhdVExMTGqxa0aZwivt
 pa/Rpd/CHcaw6Wfr4swZ2hVJSR3V7PYSCf6xlA5ORJNDclJzLAq2SeVr+RxMgoKZijK9O4NITEp
 pD+eUJ2z6HcJl93muMKmHwt0k+VjvCUCDml/XopQ==
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id
 5b1f17b1804b1-4bdcf85c5f1mr30887265e9.1.1797953242465; 
 Tue, 22 Dec 2026 07:27:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm296719265e9.3.2026.12.22.07.27.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:27:22 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 15:27:21 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
X-Gerrit-Change-Number: 2452
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2452?usp=email>
X-Gerrit-Commit: 27bbd447512e4c11b3a5d5788f8f7b701d432177
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 15:27:21 +0000
In-Reply-To: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
References: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MTY3MDAwLkk1OGVkZDMzNmIxZTE4OGM4MjQ4M2JiMWFlMDk0ODBjNzA5NTM3OGM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4439556374d2d287c90a1e906f568914e3e1ad77-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg1lx-0000000064E-1WsG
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
Content-Type: multipart/mixed; boundary="===============5824198467973333123=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5824198467973333123==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9EzkFJl1kbg="; charset=UTF-8

--9EzkFJl1kbg=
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


Patch Set 2:

(10 comments)

File=
 CMakeLists=2Etxt:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment=
/3d770e55_9f2d0671?usp=3Demail :
PS1, Line 717:         "test_sandbox"
> @a=
rne-openvpn@rfc2549=2Eorg has been pushing back on us creating a new test r=
unner for every unit=2E [=E2=80=A6]
Done


https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2452/comment/9976ec36_64807bcf?usp=3Demail :
PS1, Line 956:     =
target_sources(test_sandbox PRIVATE
> This got inserted in a weird place=2E=

Done


File src/openvpn/sandbox=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2452/comment/41206c60_73ea57c7?usp=3Demail :
PS1, Line 47: struct gc=
_arena;
> Please include the referenced headers instead=2E
Done


https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/6a150202_8c7f067c?usp=3Demai=
l :
PS1, Line 83: /** A growable list of sandbox rules, allocated from a gc=
_arena */
> Maybe we should include the gc_arena as an member of the struct=
 like we do for others?
Done


File src/openvpn/sandbox=2Ec:

https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/d0fcc611_c2ccf8ab?usp=3Demail :
=
PS1, Line 253: #ifdef TARGET_LINUX
> I wonder whether it makes sense to ext=
end this ifdef to cover more code while we only have this one  [=E2=80=A6]
=
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/d512ed72_962=
1fbf9?usp=3Demail :
PS1, Line 354:         access |=3D LANDLOCK_ACCESS_FS_W=
RITE_FILE | landlock_truncate();
> cppcheck complains `src/openvpn/sandbox=
=2E [=E2=80=A6]
Done


File tests/unit_tests/openvpn/Makefile=2Eam:

https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/802cd276_c3664097?usp=3De=
mail :
PS1, Line 22: 	sandbox_testdriver \
> See my comment in CMakeLists=
=2E [=E2=80=A6]
Done


File tests/unit_tests/openvpn/test_sandbox=2Ec:

htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/be8728e1_98469b05?usp=
=3Demail :
PS1, Line 45: #define OPTION_READ (SANDBOX_READ | SANDBOX_REPLAC=
EABLE)
> Why redefine this here? Can't we share the definition?
Done


http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/7595028b_171de621?usp=
=3Demail :
PS1, Line 94:         sandbox_rules_add(&rules, names[i], (unsig=
ned int)i, &gc);
> Why not make it `unsigned int` to begin with?
Done


htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/78692fd4_080e28c8?usp=
=3Demail :
PS1, Line 218:     assert_int_equal(fclose(fp), 0);
> cppcheck c=
omplains [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2452?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
Gerrit-Change-Number: 24=
52
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel =
<openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 22 Dec 2026 15:27:21 +=
0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>

--9EzkFJl1kbg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">View Change</a></p><p>10=
 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>File CMakeLists=2Etxt:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2452/comment/3d770e55_9f2d0671?usp=3Demail">Patch Set #1, Line 717:</a> <c=
ode style=3D"font-family:monospace,monospace">        &quot;test_sandbox&qu=
ot;</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: =
10px 0; padding: 0 10px;">@arne-openvpn@rfc2549=2Eorg has been pushing back=
 on us creating a new test runner for every unit=2E [=E2=80=A6]</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2452/comment/9976ec36_64807bcf?usp=3Demail">Patch Set #1, Line 956:</a>=
 <code style=3D"font-family:monospace,monospace">    target_sources(test_sa=
ndbox PRIVATE</code></p><p><blockquote style=3D"border-left: 1px solid #aaa=
; margin: 10px 0; padding: 0 10px;">This got inserted in a weird place=2E</=
blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;"=
><p>File src/openvpn/sandbox=2Eh:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/commen=
t/41206c60_73ea57c7?usp=3Demail">Patch Set #1, Line 47:</a> <code style=3D"=
font-family:monospace,monospace">struct gc_arena;</code></p><p><blockquote =
style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Ple=
ase include the referenced headers instead=2E</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/6a1=
50202_8c7f067c?usp=3Demail">Patch Set #1, Line 83:</a> <code style=3D"font-=
family:monospace,monospace">/** A growable list of sandbox rules, allocated=
 from a gc_arena */</code></p><p><blockquote style=3D"border-left: 1px soli=
d #aaa; margin: 10px 0; padding: 0 10px;">Maybe we should include the gc_ar=
ena as an member of the struct like we do for others?</blockquote></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done=
</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn=
/sandbox=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/d0fcc611_c2ccf8ab?=
usp=3Demail">Patch Set #1, Line 253:</a> <code style=3D"font-family:monospa=
ce,monospace">#ifdef TARGET_LINUX</code></p><p><blockquote style=3D"border-=
left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I wonder whether it=
 makes sense to extend this ifdef to cover more code while we only have thi=
s one  [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/d512ed72_9621fbf9?usp=3Demail"=
>Patch Set #1, Line 354:</a> <code style=3D"font-family:monospace,monospace=
">        access |=3D LANDLOCK_ACCESS_FS_WRITE_FILE | landlock_truncate();<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">cppcheck complains `src/openvpn/sandbox=2E [=E2=80=A6=
]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">Done</p></li></ul></li><li style=3D"margin: 0; padding: =
0;"><p>File tests/unit_tests/openvpn/Makefile=2Eam:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2452/comment/802cd276_c3664097?usp=3Demail">Patch Set #1, Line 22:</=
a> <code style=3D"font-family:monospace,monospace">	sandbox_testdriver \</c=
ode></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0=
; padding: 0 10px;">See my comment in CMakeLists=2E [=E2=80=A6]</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File t=
ests/unit_tests/openvpn/test_sandbox=2Ec:</p><ul style=3D"list-style: none;=
 padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"mar=
gin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
2/comment/be8728e1_98469b05?usp=3Demail">Patch Set #1, Line 45:</a> <code s=
tyle=3D"font-family:monospace,monospace">#define OPTION_READ (SANDBOX_READ =
| SANDBOX_REPLACEABLE)</code></p><p><blockquote style=3D"border-left: 1px s=
olid #aaa; margin: 10px 0; padding: 0 10px;">Why redefine this here? Can&#3=
9;t we share the definition?</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">Done</p></li><li style=3D"mar=
gin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/7595028b_171de621?us=
p=3Demail">Patch Set #1, Line 94:</a> <code style=3D"font-family:monospace,=
monospace">        sandbox_rules_add(&amp;rules, names[i], (unsigned int)i,=
 &amp;gc);</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; m=
argin: 10px 0; padding: 0 10px;">Why not make it `unsigned int` to begin wi=
th?</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wor=
d-wrap: break-word;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16=
px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2452/comment/78692fd4_080e28c8?usp=3Demail">Patch Set #1=
, Line 218:</a> <code style=3D"font-family:monospace,monospace">    assert_=
int_equal(fclose(fp), 0);</code></p><p><blockquote style=3D"border-left: 1p=
x solid #aaa; margin: 10px 0; padding: 0 10px;">cppcheck complains [=E2=80=
=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">change 245=
2</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5=
8edd336b1e188c82483bb1ae09480c7095378c8 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2452 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 15:=
27:21 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D=
"display:none"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>

</body></html>
--9EzkFJl1kbg=--


--===============5824198467973333123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5824198467973333123==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5824198467973333123==--

