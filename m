Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE52606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EqlfUUUr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f181wpCV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AS8n6ksU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=M7XP64w7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=YwpnoRz2/2hEfhntUlZXE5pEKLs2kHJX4eA1Afg8rus=; b=EqlfUUUrTT5dX3bdfufMWnyDhc
	GFqG606riZGRZwjxz2vN4S4KtpRortmz7ViT5ZoxQlOE1XhNcEhQ4LuNbpD/oW/6PpYx5SNQIuWd2
	Kd+BGtbcz6gt7mNdr8NJ8nNTiz+nsxsThjXP7pDa0LwG1ur1R7ELpEC69ETI1sOr2RdE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xejDq-000000005io-3SL3;
	Sat, 19 Dec 2026 01:26:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xejDp-000000005ig-1mAu
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:26:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fMBO08sxswy/kSzjhLw9AbOYT4BwAEW9ZAkojNEfjrQ=; b=f181wpCV+OrooNyr4fiQuM6S7F
 V9jJNH9D9eWunp8xz+Pn6nLhjESl3GJdcm8R2272+A/E5uyVoGs1Hvvrlne4b8BsivXWuXGqxDEWl
 g13k700HsN3q50KPOKhOXL5FVa9vpmO5hdgxNo7Q3xxQzy9xLH6n3Le7pB1XBg0etBCQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fMBO08sxswy/kSzjhLw9AbOYT4BwAEW9ZAkojNEfjrQ=; b=AS8n6ksU3+qKLHMz+EZWm2J3Hv
 E+D2mAPSiJpHD7ywhkL2kG1FTLiRSXFOs0KkjRIBagpjY9XmtadAYL7VxW3rzWwGqHzukUrygSUAQ
 aLyh6lPxU/icZY7atfbSSyzJ7nvqCyFEjLvBn0KrCdJGL8FCGjZMtskXGsOXOXJOMmMs=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xejDo-000000004QZ-1IRK for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:26:53 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so747282f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 17:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797643606; x=1798248406; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fMBO08sxswy/kSzjhLw9AbOYT4BwAEW9ZAkojNEfjrQ=;
 b=M7XP64w7KH12U9rRGNnTp8ghmjV8lWdXVFKjmHR0mhVPGW3uehnBxYEW2C8zkaS2e0
 0Ndgu9Te6LwNOpF3hpEPqfCdtdDC6XxX29Aiy1cAeEsKowjAoIWrjjF2UF1w3Sf2NBT5
 EYhanlr/t1sBY+Leyue16ZHXa3KHHUCOeTUXzpxmmJGUqPZ95JkEwyhQZQQYLQ8uy6I9
 66K98Y0CXWZR//q8vonPMeDQty1M01wnay6vzoLXCXO6SrgkPTglTAs0VZwnqxuexfSg
 R63xqs5dafGrsOQgBjBAPSbBf4mm/+LFrLDrsgWAsJIeaJ616tpUeGsZMr1R5SrurB1v
 qq/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797643606; x=1798248406;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fMBO08sxswy/kSzjhLw9AbOYT4BwAEW9ZAkojNEfjrQ=;
 b=USpYOYGEVT9slRfnOCMNuNpM4GnV4YAvBrXjWomXPBfqqzoHQVF4jrTbQUJZEGB1sK
 nScJuDjxUAYmM9Q5/WRTSSlOSxbeoElX83usc81d/W3MUyM54M0d5D4+isgtJHlkHR3T
 KRQZFINXLuhNG5FTNwPM63lrg5dGgzr4UfdheeOknpH+LqvUGPtjGxnRxf1y/e5WnTKw
 7wO73zjVtsWfNUukT3NPwjVC47T7xNW71p2rI84RZM8xfm2LZdclEUztfkvbM+lpbySM
 5STZALdBW5iAI8P5fH/ZP8sJosi3shmNhPlrCpVc4sSwG3yqxitam7F6umJpuDGVlLUH
 XHdg==
X-Gm-Message-State: AB4q+uEjHX3l0fwUIVApAXXtms68qr/quxaSSqBx4rnhAQjqibjnmehZ
 aKir+eerD8KdjPT6kYWjiLDXFd3Irbe7FbEZE5EdSj2OoYmb7FG97srShRsCd+xGJTG3JiB9b4N
 MzeVa8oJb+i8LRAo/L6Bm5XiOeZ3ZGpSwiPOVFOc311U4jmZl6l23QS2Th0+dVXnrBUb+kSU+z2
 CGvjkzHg==
X-Gm-Gg: AZFdTZdGTtMpcbss0PmGJW5wKcELDqgtHAqa8bIdS9Nm+pis+2GHr7WZQC3SokQBq1r
 1ybW2iy1S3xYJuMrk9OyhOOH5vMhDie8XHUIVBlOwix5u/JZZA5tOqStW6Vr07gngzpaTlIkjmN
 J98+fOHgjh/IwH5HPHHTdNjLnIJKQwXlG3h1yfeohFh+Es4MC63L/qQkn9o3r4UTSbqq9L0l52G
 UQLKQPAs3AmKz0dNwC29JRbFv3iP0yfiZt5ue2EspIuCE+OIDAc0u2Np/zUQp36VLey5t2maNrB
 OnH7bQgM7Fl34JUsFilJCeJJnN9qB24vmVDDl88Jc/xqp5M/N86PxXZmqCGI1bIOsn8jdFmDr1j
 HsXSTG+aHI1kwj2jsBxu+PiX1PN4zwbBYTEMT/xg64iPYkprGbUGy/hO2qHpuWtx5qb17umZG8P
 D0w/RNvuYQnYXLr6HD16hZqp7VPy6lPFHHWhkbS3OiL7XTkx1lb24Tyt22+CRa0TG+IRffP1uqt
 hrCtKxxRqjXwCmxqGb1MIcSZoCUc/oB7KeijOvuPPYYeYLGrRkglnHBRoyPphTCZvvtUc/1rhFh
 URJSA0OweT2DUaBok8Zp6vzNOXEFg+VN470cOz85OwnBucFAwToRobmeyweFXSBJuhXjuQQyLbS
 yLu/uPe3pehsGS1n1627hrCaHSmT2FBQN1WNstRRyHmEDDm9tb2qy3YaJgNUZqFzhMAWx02QLZa
 gwu11iDT6OUjxrXuJzxUrnm31Tce50R7D7IbePyw==
X-Received: by 2002:a5d:5850:0:b0:4e3:7b17:2463 with SMTP id
 ffacd0b85a97d-4ee522160c1mr3690833f8f.6.1797643605554; 
 Fri, 18 Dec 2026 17:26:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeeeffdd1dsm123784f8f.54.2026.12.18.17.26.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:26:45 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 01:26:44 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
X-Gerrit-Change-Number: 2447
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2447?usp=email>
X-Gerrit-Commit: 110852cbbcb327cd5a345b7150b165933d9a7417
References: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjAzMDAwLkk5YmE4ZDMxMTcyYzUxZDM0YjE2NTg5NjE5YTZiOTE2NjhmYTIzNDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <db99139bd6980201a1356c657d0e960280781248-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xejDo-000000004QZ-1IRK
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_openssl: Have
 OpenSSL clear the received control channel plaintext
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6310403784278367737=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6310403784278367737==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="xBkw7XrrUis="; charset=UTF-8

--xBkw7XrrUis=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2447?usp=3Demail

to review the following change=2E
=


Change subject: ssl_openssl: Have OpenSSL clear the received control chan=
nel plaintext
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


ssl_openssl: Have OpenSSL clear the received control channel plaintext

T=
he control channel carries usernames and passwords, auth tokens and the
key=
 method 2 key material=2E OpenSSL keeps received plaintext in its record
bu=
ffers until it is overwritten and frees those buffers without clearing
them=
; with SSL_MODE_RELEASE_BUFFERS that happens whenever a connection
goes idl=
e=2E On a server, the password of every client that authenticates
is left i=
n freed memory this way, and the key method 2 material that
key_state_free(=
) now wipes is still present in OpenSSL's copy=2E

Set SSL_OP_CLEANSE_PLAIN=
TEXT (OpenSSL 3=2E0 and later), which makes OpenSSL
clear the plaintext aft=
er passing it to the application and when the
connection is freed=2E LibreS=
SL and older OpenSSL versions do not have the
option and are not affected=
=2E

Found by scanning freed heap blocks for a known password while a clien=
t
authenticated against a server (--auth-user-pass, --auth-user-pass-verify=

via-env, OpenSSL 3=2E5=2E9): in each run the server freed three OpenSSL re=
cord
buffers holding the password, plus 10 to 12 blocks that later reused t=
hat
memory=2E With this change, none=2E

Assisted-by: Claude Code:claude-op=
us-5-5
Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
Signed-off-by: =
Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/ssl_openssl=2Ec
1 file =
changed, 7 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/47/2447/1

diff --git a/src/openvpn/ssl=
_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 88644c4=2E=2E41ec9c3 10064=
4
--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -2=
73,6 +273,13 @@
 #ifdef SSL_OP_NO_RENEGOTIATION
     sslopt |=3D SSL_OP_NO_=
RENEGOTIATION;
 #endif
+    /* The control channel carries usernames, passw=
ords, auth tokens and the
+     * key method 2 key material=2E Have OpenSSL=
 clear its copy of the received
+     * plaintext after passing it on, and =
when the SSL object is freed, instead
+     * of leaving it in its record b=
uffers=2E */
+#ifdef SSL_OP_CLEANSE_PLAINTEXT
+    sslopt |=3D SSL_OP_CLEAN=
SE_PLAINTEXT;
+#endif
 
 #if defined(LIBRESSL_VERSION_NUMBER) && (defined(_=
_GNUC__) || defined(__clang__))
 #pragma GCC diagnostic push

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91=
668fa2346c
Gerrit-Change-Number: 2447
Gerrit-PatchSet: 1
Gerrit-Owner: Hans=
aem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--xBkw7XrrUis=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">ssl_openssl: Have OpenSSL clear the received control channel plai=
ntext<br><br>The control channel carries usernames and passwords, auth toke=
ns and the<br>key method 2 key material=2E OpenSSL keeps received plaintext=
 in its record<br>buffers until it is overwritten and frees those buffers w=
ithout clearing<br>them; with SSL_MODE_RELEASE_BUFFERS that happens wheneve=
r a connection<br>goes idle=2E On a server, the password of every client th=
at authenticates<br>is left in freed memory this way, and the key method 2 =
material that<br>key_state_free() now wipes is still present in OpenSSL&#39=
;s copy=2E<br><br>Set SSL_OP_CLEANSE_PLAINTEXT (OpenSSL 3=2E0 and later), w=
hich makes OpenSSL<br>clear the plaintext after passing it to the applicati=
on and when the<br>connection is freed=2E LibreSSL and older OpenSSL versio=
ns do not have the<br>option and are not affected=2E<br><br>Found by scanni=
ng freed heap blocks for a known password while a client<br>authenticated a=
gainst a server (--auth-user-pass, --auth-user-pass-verify<br>via-env, Open=
SSL 3=2E5=2E9): in each run the server freed three OpenSSL record<br>buffer=
s holding the password, plus 10 to 12 blocks that later reused that<br>memo=
ry=2E With this change, none=2E<br><br>Assisted-by: Claude Code:claude-opus=
-5-5<br>Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c<br>Signed-off-=
by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>---<br>M src/openvpn/ssl_ope=
nssl=2Ec<br>1 file changed, 7 insertions(+), 0 deletions(-)<br><br></pre><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/47/2447/1</pre><pre style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;"><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/=
ssl_openssl=2Ec</span><br><span>index 88644c4=2E=2E41ec9c3 100644</span><br=
><span>--- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/=
ssl_openssl=2Ec</span><br><span>@@ -273,6 +273,13 @@</span><br><span> #ifde=
f SSL_OP_NO_RENEGOTIATION</span><br><span>     sslopt |=3D SSL_OP_NO_RENEGO=
TIATION;</span><br><span> #endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    /* The control channel carries usernames, passwords, auth =
tokens and the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
* key method 2 key material=2E Have OpenSSL clear its copy of the received<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * plaintext aft=
er passing it on, and when the SSL object is freed, instead</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+     * of leaving it in its record =
buffers=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef=
 SSL_OP_CLEANSE_PLAINTEXT</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    sslopt |=3D SSL_OP_CLEANSE_PLAINTEXT;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif</span><br><span> </span><br><span> #if d=
efined(LIBRESSL_VERSION_NUMBER) &amp;&amp; (defined(__GNUC__) || defined(__=
clang__))</span><br><span> #pragma GCC diagnostic push</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?us=
p=3Demail">change 2447</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2447?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2447 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></=
html>
--xBkw7XrrUis=--


--===============6310403784278367737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6310403784278367737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6310403784278367737==--

