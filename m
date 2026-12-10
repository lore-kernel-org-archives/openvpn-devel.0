Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68365606A325
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OKYXqXtn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hJ+ed57O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z+G1xbXs;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Nt3tGm6q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ibweN1ZJ8tlq4YmQBUq9ZYtqOjgfntTYeM3ZEQLJmU=; b=OKYXqXtnEHfRWrSFZRXbw3bO4h
	+wwot+wEus+GI3wXAhweCavaYhAXiSboiNFPdZiFwMbUGH81DrtwQMA+s6J05bEJRrMtjlBIQE34d
	YcGhNP1cQTaiqxECM7l0+eB11C2JxhZWQ6YCXRFArAgiK+dNEuGpymgkwFLU1Rwiw5MI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbljP-000000004Vp-1TUw;
	Thu, 10 Dec 2026 21:31:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xblj5-000000004VE-1z76
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:30:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6I8B2NUAvYqWWOxyRflp15TMjoti8auf+12am38R5WU=; b=hJ+ed57OF34eFOEeFuUlFtcL0A
 uDC6+MSxpG4FuRmkhgrqVLqPIm6pCTh2M4y6+kgk2mqLpTBGceiJhnAJlHZSCPjwGYH4Fig9g04Cl
 QpImgwQHWPN+H3k6QCGkH2NK6SjFAYbQ7DBnZMRTeCdJRZeTI0B+d3yga7E4FlPx6Ezg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6I8B2NUAvYqWWOxyRflp15TMjoti8auf+12am38R5WU=; b=Z+G1xbXsqlu4KmJX+RT7fffaBx
 z0UP6Fs3hiLsYvEirucNx10Rh+VmFgsh8sdmxgc+5fJUGz2J2axmiUJoFE7IN/vvimxGtOyOjHZ8z
 e1f6+EqHCn+ENAQP3ISoSuY2a4I7EpJfbk6EX2M80AI5TvRN5EwupAZdQ4lDvS+sbZzI=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbliV-0000000063O-0CqU for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:30:49 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so146925f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 13:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796938212; x=1797543012; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6I8B2NUAvYqWWOxyRflp15TMjoti8auf+12am38R5WU=;
 b=Nt3tGm6qHzGrD6+tws3DdpBtpFqwNFbQdEqgQslwGTw2OEhIDoY2MPW5szA+J0W7yL
 9Kx+J8Av+DTb+QsV3SgxEeGZueOSpzJxZdQSiciGgJm0xOnNsWCk2Zs1NyccCHQsM7+f
 zMN5miBZOwAapSjPpmIgLqjdwDjdN756fgyzYbolNYm2QuQE9kcwZbK0Jy1ahaYLLtHK
 TaXFsSBBZpFtigwf1KW1UckdU8es1OMZFQsIZyy3l2e6kHYKcgMmeXXNRqQmNRJExEAQ
 cqiatWzCXfXbm7AS/dXmJh5v/fPl9kEIM2FGxNQ7tC/M45NhC1qshD8g3Fwkro4eThhz
 /Qdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796938212; x=1797543012;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6I8B2NUAvYqWWOxyRflp15TMjoti8auf+12am38R5WU=;
 b=qLJz3mJ830VrU/tjPSYTzbDq0AtCgpOstaOr1B0vri8Duy+OLqdDb7+K72Ldf9Bj8q
 63IyMGcAIp8wvR5qDso8IskRy4RpuouazvxCwMTe75xkRN4SCcFx3e85ecQvwZhQi472
 ABNkxUyKSC4mSqGX4oAPDC0biWTQ1dJ/Q6AzlEmRX7a2ap4CVo4SfhtECLhTRHMwxOSO
 CGHVMcP3JD+3j56/VvqlWf+w7c2RybmwH7DrMryHPNbuPnVlm1iaSke9U01qW56pB+H8
 3i6aS6lZMSj8et5mM14HlOTLlpt0L0pwl91RMy40Y71Y3jjrqRYrAMKh7HWgiLG/FVDu
 fJGw==
X-Gm-Message-State: APuU4Z889vMdjJCPep0hOqM901bMa34ooFH1mS7UwjA92+AYmM80V8hB
 EUoZwcpifbM2YwX4awDYQsllBrnyiDliEDXrOviUZWyYRMZgunZyVi1RkrM1UkPmJqIrkdw+zrh
 oDSixBBDn2MvcuUTMX0HYUzVd7BLuG+UCWDfuRyGa1DAlOJ3z+Qcxa0jpUNj+Ma2M2lzD
X-Gm-Gg: AZFdTZfR7AqtqIa7AW5AQWWEzICYGiHAfQFzmy2tJtqDw1UMUg6Jc79hjGzLGdWdH9l
 pqQJsgRBvW3s//5a5kkxSsX4+mNrehuNsQiXSXY0U7w89Vgw7Gc1XH4POI8ct9r+nEfZqNaM+Mh
 uLSFFrwTJO9Kw68XV4er+dMDra3cQtAhW+P6Mq1m38Fp/2HZRG1lMbLx6yRLMoLZ69pO+Z3OAP2
 Opj82QEg9nmbmASdToOkoZN+lhibfJRDsV7GoB6jZPIZ2bhMUQGUtpwGoAOiVQYeOHdXMbW3zN+
 HNctDpbXim3zXwZLI6sIEejXAEs9uBO753GU3s28FkYb1WnVayV1NmlFtXJFOAHyRcNxRfGPMb4
 3p11nSVya47G6sbJfKmL6OPF6VzOjG3+TpjlYaanMm0ap/1baTwvHmGvuZ9BUxiMy7t2zSKSP/v
 lgbegu+TsnWSVFb+j5zxQTjWRn9rGEoj4FROFQLK86eeOdC8M73Jy6A4FJa2H2KZN4gA8S6jCiM
 OkHFkwy6Xf2RxOpm9GokA7767hPFkmD6AstY6DVCeN1j1aN3cXthY1mkgScn8nDZzfi/BXB1IR+
 fc4bc0mb5ywIl820s3IGnsURmWjbp8xJhczZl3EtfFxhQOoEVTHHzviS7Z/DdfZ+71ICHiKrz55
 NyyHV/rIWzDHPr4lzFPC3uu16OoI2UoQISZh2eKjm8zkdQ741llWFzuV6lxAPmgzoVXXaMUmTJE
 4LzdxY+eQv+tFqDaQ=
X-Received: by 2002:a05:600c:3e16:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bc27a543dbmr10143925e9.34.1796938212300; 
 Thu, 10 Dec 2026 13:30:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b1d99sm828428f8f.11.2026.12.10.13.30.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:30:12 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 21:30:07 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
X-Gerrit-Change-Number: 2393
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2393?usp=email>
X-Gerrit-Commit: 7c226344d72adc016847bd24ad7c005cb669c53d
In-Reply-To: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
References: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkljODUyY2U4OGNhMmEyNWMwMGMzMTdlZTg5Y2FlMzhhNmU5Nzc3NzNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <81dc25771c44a3c4512ad1b461ceabaecaaf133e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Headers-End: 1xbliV-0000000063O-0CqU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: event: Avoid sign
 conversion warnings related to ALLOC_ARRAY_CLEAR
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
Content-Type: multipart/mixed; boundary="===============5874715764743918809=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5874715764743918809==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+xlvdONbp4w="; charset=UTF-8

--+xlvdONbp4w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a chan=
ge=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=
=3Demail

to look at the new patch set (#2)=2E

The change is no longer sub=
mittable: checks~ChecksSubmitRule is unsatisfied now=2E


Change subject: e=
vent: Avoid sign conversion warnings related to ALLOC_ARRAY_CLEAR
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

event: Avoid sign conv=
ersion warnings related to ALLOC_ARRAY_CLEAR

capacity is int, changing tha=
t is a big change without
much upside=2E We already make sure that everythi=
ng is
positive=2E So just cast it when used as last argument
to ALLOC_ARRAY=
_CLEAR and be done with it=2E

Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6=
e977773e
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M s=
rc/openvpn/event=2Ec
1 file changed, 6 insertions(+), 24 deletions(-)


  g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/93/2393/2

=
diff --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec
index 60bcf74=2E=
=2E48ad23a 100644
--- a/src/openvpn/event=2Ec
+++ b/src/openvpn/event=2Ec
@=
@ -486,11 +486,6 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__clang_=
_)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-con=
version"
-#endif
-
 static struct event_set *
 we_init(int *maxevents, unsi=
gned int flags)
 {
@@ -519,27 +514,18 @@
     *maxevents =3D min_int(*maxev=
ents, WSA_MAXIMUM_WAIT_EVENTS);
 
     /* Allocate space for Win32 event ha=
ndles */
-    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, wes->capacity);
+    A=
LLOC_ARRAY_CLEAR(wes->events, HANDLE, (size_t)wes->capacity);
 
     /* All=
ocate space for event_set_return objects */
-    ALLOC_ARRAY_CLEAR(wes->esr=
, struct event_set_return, wes->capacity);
+    ALLOC_ARRAY_CLEAR(wes->esr,=
 struct event_set_return, (size_t)wes->capacity);
 
     dmsg(D_EVENT_WAIT,=
 "WE_INIT maxevents=3D%d capacity=3D%d", *maxevents, wes->capacity);
 
    =
 return (struct event_set *)wes;
 }
 
-#if defined(__GNUC__) || defined(__c=
lang__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif /* _WIN32 */
 
-#if d=
efined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragm=
a GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 #if EPOLL
 
 struct=
 ep_set
@@ -695,7 +681,7 @@
     /* allocate space for epoll_wait return */=

     ASSERT(*maxevents > 0);
     eps->maxevents =3D *maxevents;
-    ALLO=
C_ARRAY_CLEAR(eps->events, struct epoll_event, eps->maxevents);
+    ALLOC_=
ARRAY_CLEAR(eps->events, struct epoll_event, (size_t)eps->maxevents);
 
   =
  /* set epoll control fd */
     eps->epfd =3D fd;
@@ -905,10 +891,10 @@
 =
    pos->capacity =3D *maxevents;
 
     /* Allocate space for pollfd struc=
tures to be passed to poll() */
-    ALLOC_ARRAY_CLEAR(pos->events, struct =
pollfd, pos->capacity);
+    ALLOC_ARRAY_CLEAR(pos->events, struct pollfd, =
(size_t)pos->capacity);
 
     /* Allocate space for event_set_return objec=
ts */
-    ALLOC_ARRAY_CLEAR(pos->args, void *, pos->capacity);
+    ALLOC_=
ARRAY_CLEAR(pos->args, void *, (size_t)pos->capacity);
 
     return (struc=
t event_set *)pos;
 }
@@ -1129,16 +1115,12 @@
     ses->capacity =3D SELECT=
_MAX_FDS;
 
     /* Allocate space for event_set_return void * args */
-   =
 ALLOC_ARRAY_CLEAR(ses->args, void *, ses->capacity);
+    ALLOC_ARRAY_CLEA=
R(ses->args, void *, (size_t)ses->capacity);
 
     return (struct event_se=
t *)ses;
 }
 #endif /* SELECT */
 
-#if defined(__GNUC__) || defined(__clan=
g__)
-#pragma GCC diagnostic pop
-#endif
-
 static struct event_set *
 even=
t_set_init_simple(int *maxevents, unsigned int flags)
 {

-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6=
e977773e
Gerrit-Change-Number: 2393
Gerrit-PatchSet: 2
Gerrit-Owner: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attenti=
on: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--+xlvdONbp4w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Frank Lich=
tenheld <strong>uploaded patch set #2</strong> to this change=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail">View Ch=
ange</a></p><p>The change is no longer submittable: checks~ChecksSubmitRule=
 is unsatisfied now=2E</p><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">event: Avoid sign conversion warnin=
gs related to ALLOC_ARRAY_CLEAR<br><br>capacity is int, changing that is a =
big change without<br>much upside=2E We already make sure that everything i=
s<br>positive=2E So just cast it when used as last argument<br>to ALLOC_ARR=
AY_CLEAR and be done with it=2E<br><br>Change-Id: Ic852ce88ca2a25c00c317ee8=
9cae38a6e977773e<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>---<br>M src/openvpn/event=2Ec<br>1 file changed, 6 insertion=
s(+), 24 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/93/2393/2</pre><pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/o=
penvpn/event=2Ec b/src/openvpn/event=2Ec</span><br><span>index 60bcf74=2E=
=2E48ad23a 100644</span><br><span>--- a/src/openvpn/event=2Ec</span><br><sp=
an>+++ b/src/openvpn/event=2Ec</span><br><span>@@ -486,11 +486,6 @@</span><=
br><span> #endif</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnosti=
c push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC dia=
gnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span> static struct event_set *</span><br><span> we_in=
it(int *maxevents, unsigned int flags)</span><br><span> {</span><br><span>@=
@ -519,27 +514,18 @@</span><br><span>     *maxevents =3D min_int(*maxevents=
, WSA_MAXIMUM_WAIT_EVENTS);</span><br><span> </span><br><span>     /* Alloc=
ate space for Win32 event handles */</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    ALLOC_ARRAY_CLEAR(wes-&gt;events, HANDLE, wes-&gt;capaci=
ty);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY=
_CLEAR(wes-&gt;events, HANDLE, (size_t)wes-&gt;capacity);</span><br><span> =
</span><br><span>     /* Allocate space for event_set_return objects */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(wes=
-&gt;esr, struct event_set_return, wes-&gt;capacity);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(wes-&gt;esr, struct=
 event_set_return, (size_t)wes-&gt;capacity);</span><br><span> </span><br><=
span>     dmsg(D_EVENT_WAIT, &quot;WE_INIT maxevents=3D%d capacity=3D%d&quo=
t;, *maxevents, wes-&gt;capacity);</span><br><span> </span><br><span>     r=
eturn (struct event_set *)wes;</span><br><span> }</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defi=
ned(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma=
 GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 #endif /* _WIN32 */</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored=
 &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span> #if EPOLL</span><br><span> </span><br><span> struct ep_set</spa=
n><br><span>@@ -695,7 +681,7 @@</span><br><span>     /* allocate space for =
epoll_wait return */</span><br><span>     ASSERT(*maxevents &gt; 0);</span>=
<br><span>     eps-&gt;maxevents =3D *maxevents;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(eps-&gt;events, struct epo=
ll_event, eps-&gt;maxevents);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    ALLOC_ARRAY_CLEAR(eps-&gt;events, struct epoll_event, (size_t=
)eps-&gt;maxevents);</span><br><span> </span><br><span>     /* set epoll co=
ntrol fd */</span><br><span>     eps-&gt;epfd =3D fd;</span><br><span>@@ -9=
05,10 +891,10 @@</span><br><span>     pos-&gt;capacity =3D *maxevents;</spa=
n><br><span> </span><br><span>     /* Allocate space for pollfd structures =
to be passed to poll() */</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    ALLOC_ARRAY_CLEAR(pos-&gt;events, struct pollfd, pos-&gt;capacity);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLE=
AR(pos-&gt;events, struct pollfd, (size_t)pos-&gt;capacity);</span><br><spa=
n> </span><br><span>     /* Allocate space for event_set_return objects */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(=
pos-&gt;args, void *, pos-&gt;capacity);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(pos-&gt;args, void *, (size_t)po=
s-&gt;capacity);</span><br><span> </span><br><span>     return (struct even=
t_set *)pos;</span><br><span> }</span><br><span>@@ -1129,16 +1115,12 @@</sp=
an><br><span>     ses-&gt;capacity =3D SELECT_MAX_FDS;</span><br><span> </s=
pan><br><span>     /* Allocate space for event_set_return void * args */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(se=
s-&gt;args, void *, ses-&gt;capacity);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(ses-&gt;args, void *, (size_t)ses-=
&gt;capacity);</span><br><span> </span><br><span>     return (struct event_=
set *)ses;</span><br><span> }</span><br><span> #endif /* SELECT */</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(=
__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
</span><br><span> static struct event_set *</span><br><span> event_set_init=
_simple(int *maxevents, unsigned int flags)</span><br><span> {</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2393?usp=3Demail">change 2393</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2393?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2393 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

=
</body></html>
--+xlvdONbp4w=--


--===============5874715764743918809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5874715764743918809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5874715764743918809==--

