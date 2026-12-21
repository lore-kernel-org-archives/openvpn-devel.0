Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B347606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RTNH9CWK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RkjLGgkp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GBnQR7C8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=COQSigNf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3RcJTRHSbYRFlHjD5+FytL3bkJNeAGY29qPyBmBTrFc=; b=RTNH9CWKmLi0/58A2ylJlHKu1y
	r9l5lGNzbex+0x4P6p2SMOtuNfZ3KaB5khYv2uDyyipGKDHKMN8qsFtbr2ZHGaxsreIPKqB2lQ9dH
	OArDu7+hvgZeDJj7QtLF+hOy2OZ/l44CXdrN6g1d9VCxGB852Hzt/a4Td26G5w7v6ccs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfct2-000000004MF-3bSy;
	Mon, 21 Dec 2026 12:53:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfcsi-000000004Ll-3X6h
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:52:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3gZIJHJ7P7XA3hJ7QymrNxVG4uslaeTBOZ9uXmcyTPQ=; b=RkjLGgkp4GKc4zmrNOAFzM1hrx
 QRYcvIZ1k/hK/E2Yb3yTmoW8CwImS1PFHQBCk0zHnlu8ylIHLwSTnMTE/1SkYmhRS4/whGJce9xyi
 Mm7SYxKePPsBGZ0xq9PiWZihmSllg6QMFTUYh7wtcJKg+SHUqvUHGR+BJ/QsOBr5lHiQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3gZIJHJ7P7XA3hJ7QymrNxVG4uslaeTBOZ9uXmcyTPQ=; b=GBnQR7C8QsCxzVshdU85FXyer4
 o7uOYUNtiIThTXLSb9gyGOaOY8nI/nG8kOrDQb8TV8EE8x97vtswehD+owh1HZVv4Zoz4/RTa8hc0
 MJbXVgoLXRdTRjfu9YJve9YArkg0L8LNKi6s/du+LRcQ8CRybD0zTZnn5dF6HmHCPDP0=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfcsi-000000001UM-02Lb for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:52:48 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so9230065e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797857561; x=1798462361; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3gZIJHJ7P7XA3hJ7QymrNxVG4uslaeTBOZ9uXmcyTPQ=;
 b=COQSigNfIyTUvWDpsy5HSI48/eJ/cXtAvKzB4q7KgrevjxgD8k2tas0oou/eoKwlmF
 6ZWjeN1GN/2e0Y7+H6xylHqHeFgU0AIpx5CfK5I5nOALd6DVtUCkCsJ9n0S00Q6W6lSB
 GH6iJwazaXWcjtO8/CFGXPF8ZowTeVTSIPHd8pIzLPKm1/DLEGAWrKUGx5Ut7y+PEEM3
 vHUh4psAbUSP4RchEBeqTYwlMLo6IgxXxrmOM39sxhrV5RgLsa7iyh+3XXd2p7AYyY1I
 XK1runIRXle5Ex1GcyMRKNzpNI7GsoiTZFlEjqL7qtii/q3PUKC7ujeBFUUmo9UhuyVa
 KhnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797857561; x=1798462361;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3gZIJHJ7P7XA3hJ7QymrNxVG4uslaeTBOZ9uXmcyTPQ=;
 b=Bzb2W4v8Dwn/ytG7wUqulBjHfS3urnfjd+r+F5pUICSCJcxXj/A5TzKxUL9HVURwdf
 /dYTlL/cPYMxuperbPj3IkeaBLHth+oh6IeVa7zF9IBg8hjSAfSaHx2QjMXrJoKa/KF2
 5IQu8j+g1y2OCO2JFXo0uXmuadZuSdLPg3grYBXKKKadoXcKKrqi5QaxglENTk7N1C0A
 xtgsRImD00pcZ5q4KsVCCGgDxcDnS1/Q7WYkNYg/qNsV/tcrpb2ZgRnC+cRVeyLkEObX
 Yy1FV8PlMIGhGk8y5MYNqd6UPhBF2fqmoNojbcN8VZN7gEeJV60BseVBVq3wOrykvCFa
 tWVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2AJme2KCY/QcMBDBr9vP/PQrbDkQhrQtGjxsB7NpwBsav1sVR12R/HOqLG3AiX9lo1gEiCwYsxKXwkjNk@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGEecfXgMfZzcksYcnORoXxlZ7MD8YToCOleZywpIK9JFoh9moA
 OAJy+oV+Yss/c4a/uIz+FjRM/6sGCmJTtj8gtsiTZBdRRma88UN/SgKroCZJi+tYS+yWF48MBP8
 z7Qj9Sv10xvjRIt9sJCyaTiH2IkYHu20qkglV+5n2kiMj9S47o/7vzsTwfI058QVFbOgd
X-Gm-Gg: AZFdTZdjx3zmIxTOqDV2gXmgof56Wndt4J5jWvTnH/Q67UEp/CMj1pSH+k4CV0hud8p
 P97EF4uUoEpaKYwu5EC2zQf4iiQwr4Ze3sHU23AwDHriW6aScSEZOcnO47xokldfGLqWqaQqVtg
 8oFFGV9l5y2GAmvtjhgnDwxNiH8vDGTwoG/BIQusZKyUT5l5VLgkgUfxw29fjCBomaMpzwOR8qz
 Z19xzDiu6pbjG9u/ZEUkNx3xN26SwJ24gHlIYfX5pY6fvx/b5wtVcD/Ox3E9ftJ2zc/15fRm8Rk
 mZTd14BjQaUnUckFApSUlZY0X8W0moP5pvIhr89uY+WWkxCbdwHZq1wWiq4IMFpDA358MQVhD9f
 5Uy26OoiKEnVdaq3Bg3s0g2Y7Sa0rw/9RXYZd89aSXLqWlYD6JVfgkrbng3sFvV+uaKIvsHq5YB
 DgzXA/uk9g+7NX4TbcEcwUIEIxu7EYfuWy1kQwUKWvvh1cPUWKyLHPBMwf29jucW8W966Bw+/dV
 rD7UkTI5nkKk3lKxzoeXv+UPJTXcvqSlvnFhIRx2p1zadwzuEYD1cI9qTkppDGaZ04CO7GfEiBy
 qh5aDmYIj84+U2r+SZCWlaYtmujqgL/ZzTGVaZMo5VdQxnv2v12QFAQPzKYBx25nCByGdTRCYMY
 Qtx9Io7aRFhTgtS5uKn/CHo/rycPP3+LJY4qL0tsMlPJVP1AymfNwIluCgtlEPj2TICcsZj3KCA
 pLISoqVLauvH87u/WPU+TPF6KwJm+tG8Geif7CZF1Is7YGBcPJdUzCyLRnCr4=
X-Received: by 2002:a05:600c:4689:b0:4bd:97e8:ff39 with SMTP id
 5b1f17b1804b1-4bdb256f886mr123474045e9.27.1797857560448; 
 Mon, 21 Dec 2026 04:52:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc3a3fc58sm56861205e9.13.2026.12.21.04.52.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:52:40 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:52:38 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
X-Gerrit-Change-Number: 2452
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2452?usp=email>
X-Gerrit-Commit: 6be0daadd352bfd612b8aa94b98ca67d19f39920
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 12:52:38 +0000
In-Reply-To: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
References: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MTY3MDAwLkk1OGVkZDMzNmIxZTE4OGM4MjQ4M2JiMWFlMDk0ODBjNzA5NTM3OGM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1b305775512bace803870577c1cbc7c383a5dfd0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfcsi-000000001UM-02Lb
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
Content-Type: multipart/mixed; boundary="===============3170110082783420253=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3170110082783420253==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L5gsYB+jqd0="; charset=UTF-8

--L5gsYB+jqd0=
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


Patch Set 1:

(2 comments)

File =
src/openvpn/sandbox=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/c=
omment/86e24c83_95ff44b2?usp=3Demail :
PS1, Line 354:         access |=3D L=
ANDLOCK_ACCESS_FS_WRITE_FILE | landlock_truncate();
cppcheck complains `src=
/openvpn/sandbox=2Ec:354:49: style: Operator '|' with one operand equal to =
zero is redundant=2E [badBitmaskCheck]` (and same for all uses of `landlock=
_truncate`=2E

I guess we either need to force `LANDLOCK_ACCESS_FS_TRUNCATE=
` to be true or suppress the warnings=2E


File tests/unit_tests/openvpn/te=
st_sandbox=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/1d=
13dcfb_45cf740f?usp=3Demail :
PS1, Line 218:     assert_int_equal(fclose(fp=
), 0);
cppcheck complains

```
tests/unit_tests/openvpn/test_sandbox=2Ec:21=
8:29: error: Dereferencing 'fp' after it is deallocated / released [dealloc=
use]
    assert_int_equal(fclose(fp), 0);
```

Not sure why though=2E Looks=
 correct to me?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2452?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
58edd336b1e188c82483bb1ae09480c7095378c8
Gerrit-Change-Number: 2452
Gerrit-=
PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Fran=
k Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 21 Dec 2026 12:52:38 +0000
Gerri=
t-HasComments: Yes
Gerrit-Has-Labels: No

--L5gsYB+jqd0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">View Change</a></p><p>2 =
comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0;"><p>File src/openvpn/sandbox=2Ec:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2452/comment/86e24c83_95ff44b2?usp=3Demail">Patch Set #1, Line 354:<=
/a> <code style=3D"font-family:monospace,monospace">        access |=3D LAN=
DLOCK_ACCESS_FS_WRITE_FILE | landlock_truncate();</code></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">cppcheck compl=
ains `src/openvpn/sandbox=2Ec:354:49: style: Operator &#39;|&#39; with one =
operand equal to zero is redundant=2E [badBitmaskCheck]` (and same for all =
uses of `landlock_truncate`=2E</p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">I guess we either need to force `LANDLOC=
K_ACCESS_FS_TRUNCATE` to be true or suppress the warnings=2E</p></li></ul><=
/li><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/openvpn/t=
est_sandbox=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452/comment/1d13dcfb_45cf=
740f?usp=3Demail">Patch Set #1, Line 218:</a> <code style=3D"font-family:mo=
nospace,monospace">    assert_int_equal(fclose(fp), 0);</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">cppchec=
k complains</p><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">```<br>tests/unit_tests/openvpn/test_sandbox=
=2Ec:218:29: error: Dereferencing &#39;fp&#39; after it is deallocated / re=
leased [deallocuse]<br>    assert_int_equal(fclose(fp), 0);<br>```</pre><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">No=
t sure why though=2E Looks correct to me?</p></li></ul></li></ul><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Dem=
ail">change 2452</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2452?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8 </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2452 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, =
21 Dec 2026 12:52:38 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCo=
mments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div=
>

</body></html>
--L5gsYB+jqd0=--


--===============3170110082783420253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3170110082783420253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3170110082783420253==--

