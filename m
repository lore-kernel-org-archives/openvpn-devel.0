Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F14606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BhQxEj+z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DCRg+lTv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Uu4EXkRo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KgF7IaY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=b8jheiDFGwqkHb6bosf2wFShkxzx8dFgMm3CLCjWvtk=; b=BhQxEj+zTTXiDmNJJFlAxRMzOv
	9wLW5QiN6zcC/9m5GX8I8i9rMhqvL7iWnYZB1E/E147GxG3cNjhhT/Db9Lh3RsVHV5q/LQemHYABO
	/18w90K/an5u8AsPl+TVCjm28qKo9a9FogY3sN94Rtvkh5sEQi8kWssXq82wM2GN1Ic4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYlow-000000001k2-1a6P;
	Wed, 02 Dec 2026 15:00:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYlou-000000001jw-1UPq
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CxVA7XU4oQ0vCFgndj6ViMCZKqeGgDqFuCb0fROR1fc=; b=DCRg+lTvg3PsvvqLYT+Psf2L1W
 XDle9xH+8tubE4Zyq6xaUdfcxcaJmHuRgQngNknj6Z61oBLBWgk0FCEyjSj3Y0OKx+UEVZPqSSe9X
 FpPreZQLyKXWfpAJUyq/apa6cPi4Sj6Qr1uESP2qMHz6C11X0apetg/vzHzTTT8CwBkw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CxVA7XU4oQ0vCFgndj6ViMCZKqeGgDqFuCb0fROR1fc=; b=Uu4EXkRoNEodrbqvo76UmBYVif
 XL/snhJ+wU13y4N4/T7H+w49+4rud69v7diHrCEYRtMmJ7rxt5aZ0W0Is7VSOk1lay+qVksiaSbAl
 rt8CDzQNmQsntzR/6MoJhs7+vXfABAdIi2LQC13LQzadcCPMvRi94WbzdiJvHfwyBS/w=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYlos-000000000Yg-2U3H for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:32 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so7222840f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 07:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796223624; x=1796828424; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CxVA7XU4oQ0vCFgndj6ViMCZKqeGgDqFuCb0fROR1fc=;
 b=KgF7IaY3z0SvrhtzcoijNnAkkYtLIsfltHhHqrFdjRCZlnhiu5zi15HYMoH4ORRRfz
 owd57tw/Bwh4wDyw5LZkCzlD7+mgdcrsw20FVZHe1ocqBTR2AVM2eMZ//RpnjrDFieQZ
 6JnmHRgsil9FXPAFvjvters/uSC+dJe9GLqI+OYL5+HUgNCWg2hnl+uoq4RZVzKzQXrb
 0tLUsd/Gje3jwezjM+IhPZNOSUmSg0tb0oW5Hy28MtEdThJB6exNSMqSHyBceyYMTy0/
 IcXl/jBYvYg1hrCWqJ7EBJJDsCDC43DaxxIxxlVTUEgjTOcXahYs5+vnbUUdKfOgX5aQ
 R7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796223624; x=1796828424;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CxVA7XU4oQ0vCFgndj6ViMCZKqeGgDqFuCb0fROR1fc=;
 b=IO1JfJt/TNNHGVi8Q79O6F7lrV8omm00Lt7gLmntvqtoDhc1RzRWJKUjHNGktIdBLY
 gS/qDsybsjEf2Wl0S8viPg0etLgCzLcIlFWjBuMAVcE2s1Y/SrVMPfknY+Jj1ZK9Hi1L
 wNLGIkzSvIjOL5uqtlPFT0fq6mTjJtvCWWaJ2WRwfB4iIoajBVcoce1SX989BhKp5G1e
 ysCOKoZv/UJsPnkbgX3njk9swf2ylQN+bizuWY8pgpJejQUxGsdA8bzsYz4Tq0KLb81T
 aAfnDJonbQ6ZGSKPNn7xj7BcgSjNe8jkHl6gPmMW7m4gJxAKGvG3CZeSuUlOjeoiZDpq
 HNTw==
X-Gm-Message-State: APuU4Z/3kuWFlT+jFNQt53kxQgQcScikZDtkTp3V7U2jvfTaWRQlwhSp
 0BiQaVFABQrq41bJPpBP365uN6dBjOpcLD+mStuv8I/GEflxG3nBiOp+vwll3ksUMQEA66/hsoI
 3HRq+/v/xml0mAvj1/yejyoa+KCbdsZLZs4wP0TDgwc3bYQ6r1nNkKIzy87VVeQ05D6718sgCuL
 jDD7FaPQ==
X-Gm-Gg: AZFdTZc1SwHGucZZgo+t0tuIs8C1A3Pa7ujE4JqV3I/XOpGipQFZ21hoByLMVY0QTXz
 hyGM3gXTDaLVN2cmKb9hSODJX95VNDvdmQyf5rZIVO/UvrhTGMOeYc5+C17Zl3fmW/HtQDNhlX6
 gBGYiRi3SrwdDXQDuCyrbBK83tP9G+gMvQKF+eZgDvYcFn7HoY8J+34f34ntCuy1v5JhW0X6dDe
 YjFCIdcYo2NrRXZv/5zAjnob04loTaEQ5cS3voCkOkoeh6jW5B+10hH1ex2hfB6UBAd7QGtoZ1I
 A0E4DlCAfxK5amLKmS0Cq7D53kPjIIVGTdaQ0ys4q7jxd+KTzT04cVGaqgu55tp2iHgXFM5VQkV
 kZkVnr0ZD0EE+PVlfZ7pL50396vQDlynz1W+q3vJ+eR5nVGsZFpjUowzJCnQfu7FhIIe7RFqhM1
 zKpxG2G/nLVNnshloGfse6/U8f2WT906sKPvtsLnKJRKZ8YxTa5fhh2/dZ/UUrmHCFFvZL0Z5Pa
 45/X9RkpSNL01UBfBLK6bCnQ3qiPM3lfDmiNcatT0XmrjvZfjwhLfgFLs7TGZwBl18tBLHxTAvC
 Ukha+hU33ZsHjo09Pw9cmZo7hdL24RncAatmKSg1frwwkkbVEvAKQ4UHoXmQJdY6LXNU+zleJ+8
 BqR/0Ey/kHPiFuxyhEhw6Q3a2Z2q0+sKCh8VPP70xXB4UBqC9F2+i1BfWHgu5D3ueFSlEszR0mA
 5MckOmEoEyTPOKr2w=
X-Received: by 2002:a5d:5f88:0:b0:4b6:2bad:776f with SMTP id
 ffacd0b85a97d-4b62bad77bdmr59259531f8f.33.1796223623713; 
 Wed, 02 Dec 2026 07:00:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb4341sm76890364f8f.4.2026.12.02.07.00.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:00:23 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 15:00:23 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
X-Gerrit-Change-Number: 2393
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2393?usp=email>
X-Gerrit-Commit: 81f5e4630f4d17a3e2ea7d05cf1cb71f7fbca3de
References: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkljODUyY2U4OGNhMmEyNWMwMGMzMTdlZTg5Y2FlMzhhNmU5Nzc3NzNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a6f777e5969e648a96fe4bc87c23320c2ba61af8-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYlos-000000000Yg-2U3H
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6768058655948550000=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6768058655948550000==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wLGNK/5M3Qo="; charset=UTF-8

--wLGNK/5M3Qo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2393?usp=3Demail

to review the following change=2E
=


Change subject: event: Avoid sign conversion warnings related to ALLOC_AR=
RAY_CLEAR
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

e=
vent: Avoid sign conversion warnings related to ALLOC_ARRAY_CLEAR

capacity=
 is int, changing that is a big change without
much upside=2E We already ma=
ke sure that everything is
positive=2E So just cast it when used as last ar=
gument
to ALLOC_ARRAY_CLEAR and be done with it=2E

Change-Id: Ic852ce88ca2=
a25c00c317ee89cae38a6e977773e
Signed-off-by: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
---
M src/openvpn/event=2Ec
1 file changed, 6 insertions(+), =
24 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/93/2393/1

diff --git a/src/openvpn/event=2Ec b/src/openvpn/even=
t=2Ec
index d083085=2E=2Ea10a4a0 100644
--- a/src/openvpn/event=2Ec
+++ b/s=
rc/openvpn/event=2Ec
@@ -486,11 +486,6 @@
 #endif
 }
 
-#if defined(__GNUC_=
_) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnost=
ic ignored "-Wsign-conversion"
-#endif
-
 static struct event_set *
 we_ini=
t(int *maxevents, unsigned int flags)
 {
@@ -519,27 +514,18 @@
     *maxeve=
nts =3D min_int(*maxevents, WSA_MAXIMUM_WAIT_EVENTS);
 
     /* Allocate sp=
ace for Win32 event handles */
-    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, =
wes->capacity);
+    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, (size_t)wes->ca=
pacity);
 
     /* Allocate space for event_set_return objects */
-    ALLO=
C_ARRAY_CLEAR(wes->esr, struct event_set_return, wes->capacity);
+    ALLOC=
_ARRAY_CLEAR(wes->esr, struct event_set_return, (size_t)wes->capacity);
 
 =
    dmsg(D_EVENT_WAIT, "WE_INIT maxevents=3D%d capacity=3D%d", *maxevents, =
wes->capacity);
 
     return (struct event_set *)wes;
 }
 
-#if defined(__=
GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif=
 /* _WIN32 */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC d=
iagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
=
-
 #if EPOLL
 
 struct ep_set
@@ -695,7 +681,7 @@
     /* allocate space fo=
r epoll_wait return */
     ASSERT(*maxevents > 0);
     eps->maxevents =3D=
 *maxevents;
-    ALLOC_ARRAY_CLEAR(eps->events, struct epoll_event, eps->m=
axevents);
+    ALLOC_ARRAY_CLEAR(eps->events, struct epoll_event, (size_t)=
eps->maxevents);
 
     /* set epoll control fd */
     eps->epfd =3D fd;
@=
@ -905,10 +891,10 @@
     pos->capacity =3D *maxevents;
 
     /* Allocate =
space for pollfd structures to be passed to poll() */
-    ALLOC_ARRAY_CLEA=
R(pos->events, struct pollfd, pos->capacity);
+    ALLOC_ARRAY_CLEAR(pos->e=
vents, struct pollfd, (size_t)pos->capacity);
 
     /* Allocate space for =
event_set_return objects */
-    ALLOC_ARRAY_CLEAR(pos->args, void *, pos->=
capacity);
+    ALLOC_ARRAY_CLEAR(pos->args, void *, (size_t)pos->capacity)=
;
 
     return (struct event_set *)pos;
 }
@@ -1129,16 +1115,12 @@
     se=
s->capacity =3D SELECT_MAX_FDS;
 
     /* Allocate space for event_set_retu=
rn void * args */
-    ALLOC_ARRAY_CLEAR(ses->args, void *, ses->capacity);=

+    ALLOC_ARRAY_CLEAR(ses->args, void *, (size_t)ses->capacity);
 
     r=
eturn (struct event_set *)ses;
 }
 #endif /* SELECT */
 
-#if defined(__GNU=
C__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 static st=
ruct event_set *
 event_set_init_simple(int *maxevents, unsigned int flags)=

 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic852ce88ca2a=
25c00c317ee89cae38a6e977773e
Gerrit-Change-Number: 2393
Gerrit-PatchSet: 1
=
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--wLGNK/5M3Qo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">event: Avoid sign conversion warnings related to ALLOC_ARR=
AY_CLEAR<br><br>capacity is int, changing that is a big change without<br>m=
uch upside=2E We already make sure that everything is<br>positive=2E So jus=
t cast it when used as last argument<br>to ALLOC_ARRAY_CLEAR and be done wi=
th it=2E<br><br>Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e<br>Sig=
ned-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M s=
rc/openvpn/event=2Ec<br>1 file changed, 6 insertions(+), 24 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/93/2393/1</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/event=2Ec b/src/o=
penvpn/event=2Ec</span><br><span>index d083085=2E=2Ea10a4a0 100644</span><b=
r><span>--- a/src/openvpn/event=2Ec</span><br><span>+++ b/src/openvpn/event=
=2Ec</span><br><span>@@ -486,11 +486,6 @@</span><br><span> #endif</span><br=
><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsi=
gn-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 static struct event_set *</span><br><span> we_init(int *maxevents, unsigne=
d int flags)</span><br><span> {</span><br><span>@@ -519,27 +514,18 @@</span=
><br><span>     *maxevents =3D min_int(*maxevents, WSA_MAXIMUM_WAIT_EVENTS)=
;</span><br><span> </span><br><span>     /* Allocate space for Win32 event =
handles */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_A=
RRAY_CLEAR(wes-&gt;events, HANDLE, wes-&gt;capacity);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(wes-&gt;events, HAN=
DLE, (size_t)wes-&gt;capacity);</span><br><span> </span><br><span>     /* A=
llocate space for event_set_return objects */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(wes-&gt;esr, struct event_set=
_return, wes-&gt;capacity);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ALLOC_ARRAY_CLEAR(wes-&gt;esr, struct event_set_return, (size_t=
)wes-&gt;capacity);</span><br><span> </span><br><span>     dmsg(D_EVENT_WAI=
T, &quot;WE_INIT maxevents=3D%d capacity=3D%d&quot;, *maxevents, wes-&gt;ca=
pacity);</span><br><span> </span><br><span>     return (struct event_set *)=
wes;</span><br><span> }</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #endif /* _WIN32 */</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defin=
ed(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&q=
uot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #if EPOLL</spa=
n><br><span> </span><br><span> struct ep_set</span><br><span>@@ -695,7 +681=
,7 @@</span><br><span>     /* allocate space for epoll_wait return */</span=
><br><span>     ASSERT(*maxevents &gt; 0);</span><br><span>     eps-&gt;max=
events =3D *maxevents;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    ALLOC_ARRAY_CLEAR(eps-&gt;events, struct epoll_event, eps-&gt;maxevent=
s);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_=
CLEAR(eps-&gt;events, struct epoll_event, (size_t)eps-&gt;maxevents);</span=
><br><span> </span><br><span>     /* set epoll control fd */</span><br><spa=
n>     eps-&gt;epfd =3D fd;</span><br><span>@@ -905,10 +891,10 @@</span><br=
><span>     pos-&gt;capacity =3D *maxevents;</span><br><span> </span><br><s=
pan>     /* Allocate space for pollfd structures to be passed to poll() */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(=
pos-&gt;events, struct pollfd, pos-&gt;capacity);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(pos-&gt;events, struct =
pollfd, (size_t)pos-&gt;capacity);</span><br><span> </span><br><span>     /=
* Allocate space for event_set_return objects */</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(pos-&gt;args, void *, pos-=
&gt;capacity);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    A=
LLOC_ARRAY_CLEAR(pos-&gt;args, void *, (size_t)pos-&gt;capacity);</span><br=
><span> </span><br><span>     return (struct event_set *)pos;</span><br><sp=
an> }</span><br><span>@@ -1129,16 +1115,12 @@</span><br><span>     ses-&gt;=
capacity =3D SELECT_MAX_FDS;</span><br><span> </span><br><span>     /* Allo=
cate space for event_set_return void * args */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(ses-&gt;args, void *, ses-&g=
t;capacity);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALL=
OC_ARRAY_CLEAR(ses-&gt;args, void *, (size_t)ses-&gt;capacity);</span><br><=
span> </span><br><span>     return (struct event_set *)ses;</span><br><span=
> }</span><br><span> #endif /* SELECT */</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__cla=
ng__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diag=
nostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static s=
truct event_set *</span><br><span> event_set_init_simple(int *maxevents, un=
signed int flags)</span><br><span> {</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail">change =
2393</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2393 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--wLGNK/5M3Qo=--


--===============6768058655948550000==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6768058655948550000==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6768058655948550000==--

