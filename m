Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACF86071079
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MEaoUfSz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LmlSW9Oa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Sx95AEbN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=A/a61sP9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=J7c9ubs+CKiEU/MYLikUBv4QnUOlP7Y6/XXvw50jU58=; b=MEaoUfSzUAbCm/vDILefmRW6+A
	UR73nq/2LMYa1a+ZY1/BNR5DVvmwnj6rzRtQfmjkthBU8zjcZV49+Bn6vhrAi6WBwNUyu38MwAQa6
	e9GXb/QguX97hRa35IKDmw/mN6m1UwM6FIpaaA85zalssh/j2LSZP8Yp4ErsAcA55RxQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfhJl-000000002Jo-1DNb;
	Mon, 21 Dec 2026 17:37:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfhJi-000000002JY-27RB
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3iz0f1gjCZQm2D0TiAw0sIvqAZdb8ksp44f/DqjADoU=; b=LmlSW9OaPQYCkeWSYyebayQ93w
 i32FaCGz1tk1IJ8drfxaiwvZGXKyG/vPgwf2D+41VmK6KoWbtKyQkn7I4dDJtaRd3oBPyALbnwqQf
 Z64jOoNNNcinBXX/pHTkAPGLMx5VMxBCgMlgtHY1vy7xC2dBOebncyPiqkIv5JL4fTz4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3iz0f1gjCZQm2D0TiAw0sIvqAZdb8ksp44f/DqjADoU=; b=Sx95AEbNseOzdN2Yq06jkbOekB
 JPoG5qF43uLBLAd5bj8hVWAKoKEkkcHoUxXVb4gp3utd7Y6LdkWfH9SqGS0e+zDvEs2eCXK2l9fGW
 w+P3wJ/IMtoy6y2ftW7eVKid2wy7A2jO6q7hx/wuJoQoj2caVDxhaccvdRS7zRxXBE10=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfhJf-000000000EP-3bbr for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:58 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so267055e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 09:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797874609; x=1798479409; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3iz0f1gjCZQm2D0TiAw0sIvqAZdb8ksp44f/DqjADoU=;
 b=A/a61sP94Xmz5MrHAan1Sx4m67mfy4bLcF+2t5HuRfFla33mVxmNn770vuSZo3B80A
 F9vB67nV+7mn7QSvLVZ2g1tNJcC5aq3cuPu18QWXWs1meFK5kdK/qz2BbCy623pX+Djy
 WoJpWTaYiWfMxmzMx/S3jyTEclzqekbCXHRUI+wAPQEIOo2/cmCVXcYJBJ96uwUiNEHc
 emV35gwxHrTk38u7DXLKbWr143TnnZPtrS/6i4okLoWbtblHPaXJZ/k/ELP9GyaGyBNW
 9Zz0Xe7xsrf23E3CfqNamSXi1Dl867RkIfN+JO2/4vjzEI/uvx2wPxIoaBXhLVblIKho
 gz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874609; x=1798479409;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3iz0f1gjCZQm2D0TiAw0sIvqAZdb8ksp44f/DqjADoU=;
 b=BMNXns5OJ1NAdRnG45gIiJFvVPm5r603iGaLOxQMMRZubAUkKxT08uUcNdtpFEY1uM
 Fu3MT5y0SE6TAYqc5k06lGhign+13aj1/dZZRT5F/eU9PWZyWak79tMEBgTxzEWd0H+H
 6kUEKrYorJwkEbUC7FcTbO8Pj9OS4G8vFceRQkLDgPIA8hotytP9gIiX1he04aUf5rvr
 cVGsQwbos9meoXHXscnEoECjLbhB7ZXDD/u+uBvI09V+71vHXk8BBJEYoLlRcW3SjS9A
 kw+3PP8STxjsdwzA1tZjXuknr6WwI2fABrDLnEfPqDKftaEXjkpy1DPKQ82s7SlFsYw4
 WtGQ==
X-Gm-Message-State: AB4q+uHwpQLTO+8q0pHBFnoDFrg00+bP3BubGXrBWOGu9h76fep67Pj3
 DkPn1I6j518zaUo4pez1hP8Ji9qXT8QGWEXl/CXFp7oQakOZmIQb2vhJfCxHx2E0BxQ2C5fxWMD
 YLw8BXvdjAtEbKVToN2gifiv8NTxJRh6KlfJqMM6YB9oqSmGj87o8RrgPPYR/nNK1p+UW2BlIRz
 p/sY8ToA==
X-Gm-Gg: AZFdTZdMj8b4ky0Z1bNOgqgv9rX6iDjmKXGywtv9wjK+RpYA37dh5fRgCo/YMpuvJE8
 j+Wz/gyUtUeSDjXlem8EnE4ebPDiXLhPyra7ZVhluv7gpKXcBv8be3NUMxoPuP6ih76K2gPXPPY
 NBexXcZ9CVPcdfiQnpHTIyhKstzFMsqLgIvu9gOYxhcsvgHaBt2Ii8R+4Hbiop0k7R9p0Tj6oF4
 ihTnQ7xKdZfiGdYgyUgi6iqz+KLQa8BM5dqBA7+qwdzjfRYyYNNDqa+xbTZIMWhIH2VPynPza3s
 HPd+0GR9O/Cc4iR8mVJda1QJtAWk8T3cRZcO/6I4GOHHrjDRy5s12O0IVSVpe9bUfU2rlsR/jZB
 4dqgdV941e7FCT9hbM7I+3Nx2IdrjE9gTJ+Ld5OxDDJwUxcgYaUyu8dYWSWmtRvmkR4Z3gjPwW5
 K//Y2xQ091AUOYRv3yZTd6TEUAqH6DppdxuVx5CxLbuNBNOD2OoURgGmC0oy2CJULiz1vlWNnU6
 s5aUoqoV9zQ8qCCzChI7bixqwsxnrh9K/RQaiYxrB+s2XjyJR2cvbfCMgllrMzMfSlFF+wVYeqg
 3wclAZXeYPWlYb1BraTAhaAbR8a98IV1iYtgRWIQyoAlhMLkpJvmAQivkE6yBNiH4YsNBloE+fj
 XaXoYOhOBHXYRNaQJtNfqmG2ghak7SN8ySir7M8rHkGyPbv0i0/kj3g4S2CBwD1zAn8DqdoUvcq
 ZJLpC0rvlpENxv8mHLflfSc+fJigBFml5BFmWW2w==
X-Received: by 2002:a05:600c:3f0d:b0:4bd:8348:62b1 with SMTP id
 5b1f17b1804b1-4bdb254e0c3mr118088195e9.13.1797874608918; 
 Mon, 21 Dec 2026 09:36:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed191sm217221785e9.9.2026.12.21.09.36.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:36:48 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 17:36:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
X-Gerrit-Change-Number: 2458
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2458?usp=email>
X-Gerrit-Commit: d65aceb5ebb7609b1a7bcdc57f8749a2fd75ab18
References: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkkzMDVlMDljZWI4ZmU0NzI3NjM4YjM5ZTIwY2M3MzhhYTIzZjJmNDNjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <326ab0059a1df23c91841933fa4ec8fe38dfe16d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhJf-000000000EP-3bbr
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: Do not
 pretend getpeername returns a socket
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8689030821836616709=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8689030821836616709==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LpkUzOnf1Mc="; charset=UTF-8

--LpkUzOnf1Mc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2458?usp=3Demail

to review the following change=2E
=


Change subject: socket: Do not pretend getpeername returns a socket
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket: Do not p=
retend getpeername returns a socket

getpeername only returns a success ind=
icator=2E
This still seems to work by accident, but is
definitely wrong=2E =
Found due to the sign-conversion
warning this causes on Windows=2E

Change-=
Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
Signed-off-by: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
---
M src/openvpn/socket=2Ec
1 file changed, =
4 insertions(+), 6 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/58/2458/1

diff --git a/src/openvpn/socket=2Ec b=
/src/openvpn/socket=2Ec
index 27b4236=2E=2Ec579788 100644
--- a/src/openvpn=
/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -471,15 +471,13 @@
      */
   =
  socklen_t remote_len_af =3D af_addr_size(act->dest=2Eaddr=2Esa=2Esa_famil=
y);
     socklen_t remote_len =3D sizeof(act->dest=2Eaddr);
-    socket_des=
criptor_t new_sd;
+    socket_descriptor_t new_sd =3D SOCKET_UNDEFINED;
 
 =
    CLEAR(*act);
 
     if (nowait)
     {
-        new_sd =3D getpeername(=
sd, &act->dest=2Eaddr=2Esa, &remote_len);
-
-        if (!socket_defined(ne=
w_sd))
+        if (getpeername(sd, &act->dest=2Eaddr=2Esa, &remote_len) !=
=3D 0)
         {
             msg(D_LINK_ERRORS | M_ERRNO, "TCP: getpeerna=
me() failed");
         }
@@ -503,14 +501,14 @@
         ++foo;
         if=
 (foo & 1)
         {
-            new_sd =3D -1;
+            new_sd =3D S=
OCKET_UNDEFINED;
         }
     }
 #endif
 
     if (!socket_defined(new_s=
d))
     {
-        msg(D_LINK_ERRORS | M_ERRNO, "TCP: accept(%d) failed", =
(int)sd);
+        msg(D_LINK_ERRORS | M_ERRNO, "TCP: accept(" SOCKET_PRINT=
F ") failed", sd);
     }
     /* only valid if we have remote_len_af!=3D0 =
*/
     else if (remote_len_af && remote_len !=3D remote_len_af)

-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I305e09ceb8fe4727638b39e20c=
c738aa23f2f43c
Gerrit-Change-Number: 2458
Gerrit-PatchSet: 1
Gerrit-Owner: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--LpkUzOnf1Mc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">socket: Do not pretend getpeername returns a socket<br><br=
>getpeername only returns a success indicator=2E<br>This still seems to wor=
k by accident, but is<br>definitely wrong=2E Found due to the sign-conversi=
on<br>warning this causes on Windows=2E<br><br>Change-Id: I305e09ceb8fe4727=
638b39e20cc738aa23f2f43c<br>Signed-off-by: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt;<br>---<br>M src/openvpn/socket=2Ec<br>1 file changed, 4 i=
nsertions(+), 6 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerr=
it=2Eopenvpn=2Enet:29418/openvpn refs/changes/58/2458/1</pre><pre style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git =
a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 27b=
4236=2E=2Ec579788 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span=
><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -471,15 +471,13 =
@@</span><br><span>      */</span><br><span>     socklen_t remote_len_af =
=3D af_addr_size(act-&gt;dest=2Eaddr=2Esa=2Esa_family);</span><br><span>   =
  socklen_t remote_len =3D sizeof(act-&gt;dest=2Eaddr);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    socket_descriptor_t new_sd;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t new_s=
d =3D SOCKET_UNDEFINED;</span><br><span> </span><br><span>     CLEAR(*act);=
</span><br><span> </span><br><span>     if (nowait)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        new_sd =3D get=
peername(sd, &amp;act-&gt;dest=2Eaddr=2Esa, &amp;remote_len);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        if (!socket_defined(new_sd))</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (getpeername(sd, &amp;act-&g=
t;dest=2Eaddr=2Esa, &amp;remote_len) !=3D 0)</span><br><span>         {</sp=
an><br><span>             msg(D_LINK_ERRORS | M_ERRNO, &quot;TCP: getpeerna=
me() failed&quot;);</span><br><span>         }</span><br><span>@@ -503,14 +=
501,14 @@</span><br><span>         ++foo;</span><br><span>         if (foo =
&amp; 1)</span><br><span>         {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            new_sd =3D -1;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            new_sd =3D SOCKET_UNDEFINED;</span><br><sp=
an>         }</span><br><span>     }</span><br><span> #endif</span><br><spa=
n> </span><br><span>     if (!socket_defined(new_sd))</span><br><span>     =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(D_LINK_E=
RRORS | M_ERRNO, &quot;TCP: accept(%d) failed&quot;, (int)sd);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LINK_ERRORS | M_ER=
RNO, &quot;TCP: accept(&quot; SOCKET_PRINTF &quot;) failed&quot;, sd);</spa=
n><br><span>     }</span><br><span>     /* only valid if we have remote_len=
_af!=3D0 */</span><br><span>     else if (remote_len_af &amp;&amp; remote_l=
en !=3D remote_len_af)</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail">change 2458</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none=
"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branc=
h: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I305e09ceb8=
fe4727638b39e20cc738aa23f2f43c </div>
<div style=3D"display:none"> Gerrit-C=
hange-Number: 2458 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 <=
/div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--LpkUzOnf1Mc=--


--===============8689030821836616709==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8689030821836616709==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8689030821836616709==--

