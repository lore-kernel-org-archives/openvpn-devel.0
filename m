Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2E8606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PvjGAE6Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SyR8jZmX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J1RBI3p4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=B/nac77c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AIQCUH6x3dmA2ljBJOecDrPNjO+ih8+4ZUDLJV2qYCM=; b=PvjGAE6YJNlchvx4mJorlsq3JU
	jLV8JTTqJDZaBtcj3NZsCZ7pMDBSNOEXyJFYwKuL/+c0YINkyWFiffRYYpII6VAZPS4NHk0F+7lj5
	V1oggoWxqHg6mwuxHfTj2647+v0Okw/2g+ufOMdxSScrO4LszprCtNbuCqaaELASMAmY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2na-000000007Ka-1xKv;
	Fri, 11 Dec 2026 15:44:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2nZ-000000007KP-2NXt
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:44:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yzQpzV2BH9r9v7biPGuArgURWCCHnM+QFN6XIjUz1U4=; b=SyR8jZmXHbdWU/Yxb1SAmUfVdK
 X1HCnItPm5V+LEmFeUDzMDuYIOn1GpYSCcpxN7cm2BIVgB2SHHNTuK7OxC613s2+npoRyUmmH3iGV
 jDWIujDzkQ90/EpNPGBAwnH9lZ2cO0gERIzHU9rYZ2PI+AQDFXht7i6U4UwUwhynU8eQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yzQpzV2BH9r9v7biPGuArgURWCCHnM+QFN6XIjUz1U4=; b=J1RBI3p4HTdvbPxh/NwOI7TgZu
 KJhOQrUuuDzqVRgEvV47TKgT0dZiBNHK19cEbPXWqjGXP4150gzlJnKCE6/otVY69B5wdCz/x8IDh
 JUVgN0O3yU+PFv0MyQ6GWGDrTiImJiIq+UuWM40xEQZq0i5x1yxGEp5yu/mFZyGJHxLQ=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2nR-000000003SC-401W for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:44:35 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so683976f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797003867; x=1797608667; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yzQpzV2BH9r9v7biPGuArgURWCCHnM+QFN6XIjUz1U4=;
 b=B/nac77c/NxCOWXzCFXmDI0F2XYJA0qXUe0CEDf+7JiIciolwLStOD4nA28+oqDaee
 6B8Fav4Sro2wKpRmqTPbrc5PqT/0lib+3oTZJu0sy4jhLh0Si8ASSm42evy+taAQTR/5
 Cohf75wKfniCV79u0nxiZ1Oki/LXM6MsT7tNN0gd/vSYCWAhtbqhHTiuAvHnE0lgRVrf
 zoF+n99c1zpCvLtRvpOZJxWLKSpqCWYv/49ZVZJ+u09zKrvnVWlsXRi+7QYKnwjvrzL6
 l0OwbWBPLGRW5biIA2UiLhUe3S6+96919p8uPE8Obv7ARDyrRBe0MV7nfch6dsbuCqa4
 2pWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797003867; x=1797608667;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yzQpzV2BH9r9v7biPGuArgURWCCHnM+QFN6XIjUz1U4=;
 b=Qq2+AVjB8dLKsljfsScfWmXVp8/9W/HdO9VXGgPVp1smkb6LGX8cjC3gBKZcei+3sP
 RUDIAL0brRqlWCfyImNzd+AsZAKFEus85MyNWQDSluF/BEhtI6tt+msRSxyXfEpT9ABo
 egN2I3Owgg2nuVVwqpHmdwbQ1hrJjYr4jn8qRsGJ6I6TTDLZ5/C7d7pLUTYaq0U/nIK7
 kGnq53CPGMG7TnvyIeOR+sOWww0DWqAbv9BTr/OkVErEaJqhI7zmdr1qxkoYgJRNnCGj
 u/17GVqG5dF8/9oTAwl09/iFHZK6f6NdES/yDNBTtSIfgI4icmtzwElIMi2x9TWKlxu0
 OMUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHps5i0NRQG4ilb5WU36YEXJeMC+1s0Qz9cjY/1RUwClpeQy9Y4h3OnEf/z5nxOx0nJ8XAkMPJdKXaD2/p3@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFTWKkQl3a8gHqWCvaa4N6ZcvqpX61EW3sYknLmuKxvoIKDYUx7
 hglzLO41/QG1Z4WbiTOGJXbZSkq6qs28+RYG2oMCeS81U/KWLeiESFb4glu9Y6aGF+K2jF0WL2B
 vzcP/TzL1s1hHzUgwwqbaLAaTuzwy5sCPhyTc8heBA/uYMV0BplvaLfpkSGHd4cQlIB7/
X-Gm-Gg: AZFdTZdiNqVwq/fwWW+P1hKOLGuSJ3BRE3cmAjsKqUCCjStebVZkawcSobT2vIrHG6Y
 gplcFZyiMIEr06ZoyQHljdkPMc1UvrzrDjxf/E6UYycfqC/Jtuoh1f6A1PqrUtwlixnkZ5lF9p+
 JbqybbTDvNiSNWXaZYhKbc+laqNweMkXbtb5gdQeZNephmMOAgwd7Q6tbGS7L65ZOdyPYY2/yyT
 EwYq0RyjJD/EN8IupQJ9FMGhXqoo4s5YVypDyaxxvo6Gor0bx7+cETmcqqcb+LWQMmciycFY0VZ
 0X5eNaJR7mtnIYOUVIRb+hM8U3ARHrtw+O3Mq1mFOXmIlhQ4mdBox+56Ea9Mk0YnO31MldCcYUK
 eocpiYN45ZOmU6SQkOwDynwS8WJV9khX1ThPYHw6CyMAym1AtLCwpdHi7cZDvJ1A7k3TKXOC7t+
 uO5ZPTzmOhYOCtDz2xSUcU7VA3ApFOxEC5Cy/dc6YQjNxb7wYmfuMDOZZ0K5tC8yXaKNYcZbIlr
 oSyOQIvDgqUMl0ji5MsAyATfKcptRysOtXBSkGaQtfLqS0QCwsodOic5J/jCsvZhm0FotQYg+zI
 V6ph6Fe/p2tHn1o772EGEGpGAvJ30Opr+MeoaNF1YWcD7I1MKkkWP7yvfPwfihcPw3i/5qmkVwP
 fGmGY0mskfNsj88mkkMUCmXo+y0u12VR5UgvFKbarpYB6Ijb44WLEcIMhrhJhL/TGH4J3Zw1fiW
 VarRyYcQEiLimQxc0ZydUeVvmi/sf7MJVFrpOY
X-Received: by 2002:a05:6000:2aca:b0:4a6:5a2a:f5a3 with SMTP id
 ffacd0b85a97d-4e33a1403f6mr3973472f8f.3.1797003867169; 
 Fri, 11 Dec 2026 07:44:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f9596sm6157437f8f.7.2026.12.11.07.44.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:44:26 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:44:26 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
X-Gerrit-Change-Number: 2393
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2393?usp=email>
X-Gerrit-Commit: 21fa5667101956f4d18bd837ecdcb8a1ab0e1e67
In-Reply-To: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
References: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkljODUyY2U4OGNhMmEyNWMwMGMzMTdlZTg5Y2FlMzhhNmU5Nzc3NzNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5b4690bc79ee337febc7a77bce407a134faf2740-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2nR-000000003SC-401W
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1028306923160474899=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1028306923160474899==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="xiYGIgPzCgQ="; charset=UTF-8

--xiYGIgPzCgQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2393?usp=3Demail )

Change subject: event: Avoid sign conversio=
n warnings related to ALLOC_ARRAY_CLEAR
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

event: Avoid sign conversion warnings related =
to ALLOC_ARRAY_CLEAR

capacity is int, changing that is a big change withou=
t
much upside=2E We already make sure that everything is
positive=2E So jus=
t cast it when used as last argument
to ALLOC_ARRAY_CLEAR and be done with =
it=2E

Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
Signed-off-by: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
393
Message-Id: <20261207215143=2E23214-1-gert@greenie=2Emuc=2Ede>
URL: htt=
ps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42=
544=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/=
openvpn/event=2Ec
1 file changed, 6 insertions(+), 24 deletions(-)




diff=
 --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec
index 60bcf74=2E=2E4=
8ad23a 100644
--- a/src/openvpn/event=2Ec
+++ b/src/openvpn/event=2Ec
@@ -4=
86,11 +486,6 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-=
#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-convers=
ion"
-#endif
-
 static struct event_set *
 we_init(int *maxevents, unsigned=
 int flags)
 {
@@ -519,27 +514,18 @@
     *maxevents =3D min_int(*maxevents=
, WSA_MAXIMUM_WAIT_EVENTS);
 
     /* Allocate space for Win32 event handle=
s */
-    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, wes->capacity);
+    ALLOC=
_ARRAY_CLEAR(wes->events, HANDLE, (size_t)wes->capacity);
 
     /* Allocat=
e space for event_set_return objects */
-    ALLOC_ARRAY_CLEAR(wes->esr, st=
ruct event_set_return, wes->capacity);
+    ALLOC_ARRAY_CLEAR(wes->esr, str=
uct event_set_return, (size_t)wes->capacity);
 
     dmsg(D_EVENT_WAIT, "WE=
_INIT maxevents=3D%d capacity=3D%d", *maxevents, wes->capacity);
 
     ret=
urn (struct event_set *)wes;
 }
 
-#if defined(__GNUC__) || defined(__clang=
__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif /* _WIN32 */
 
-#if defin=
ed(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GC=
C diagnostic ignored "-Wsign-conversion"
-#endif
-
 #if EPOLL
 
 struct ep_=
set
@@ -695,7 +681,7 @@
     /* allocate space for epoll_wait return */
   =
  ASSERT(*maxevents > 0);
     eps->maxevents =3D *maxevents;
-    ALLOC_AR=
RAY_CLEAR(eps->events, struct epoll_event, eps->maxevents);
+    ALLOC_ARRA=
Y_CLEAR(eps->events, struct epoll_event, (size_t)eps->maxevents);
 
     /*=
 set epoll control fd */
     eps->epfd =3D fd;
@@ -905,10 +891,10 @@
     =
pos->capacity =3D *maxevents;
 
     /* Allocate space for pollfd structure=
s to be passed to poll() */
-    ALLOC_ARRAY_CLEAR(pos->events, struct poll=
fd, pos->capacity);
+    ALLOC_ARRAY_CLEAR(pos->events, struct pollfd, (siz=
e_t)pos->capacity);
 
     /* Allocate space for event_set_return objects *=
/
-    ALLOC_ARRAY_CLEAR(pos->args, void *, pos->capacity);
+    ALLOC_ARRA=
Y_CLEAR(pos->args, void *, (size_t)pos->capacity);
 
     return (struct ev=
ent_set *)pos;
 }
@@ -1129,16 +1115,12 @@
     ses->capacity =3D SELECT_MAX=
_FDS;
 
     /* Allocate space for event_set_return void * args */
-    ALL=
OC_ARRAY_CLEAR(ses->args, void *, ses->capacity);
+    ALLOC_ARRAY_CLEAR(se=
s->args, void *, (size_t)ses->capacity);
 
     return (struct event_set *)=
ses;
 }
 #endif /* SELECT */
 
-#if defined(__GNUC__) || defined(__clang__)=

-#pragma GCC diagnostic pop
-#endif
-
 static struct event_set *
 event_se=
t_init_simple(int *maxevents, unsigned int flags)
 {

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
=
Gerrit-Change-Number: 2393
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--xiYGIgPzCgQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2393?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">event: Avoid sign conversion warni=
ngs related to ALLOC_ARRAY_CLEAR<br><br>capacity is int, changing that is a=
 big change without<br>much upside=2E We already make sure that everything =
is<br>positive=2E So just cast it when used as last argument<br>to ALLOC_AR=
RAY_CLEAR and be done with it=2E<br><br>Change-Id: Ic852ce88ca2a25c00c317ee=
89cae38a6e977773e<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Ge=
rrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393<br>Message-Id: &l=
t;20261207215143=2E23214-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42544=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/event=2Ec<br>1 file changed, 6 insertions(+), 24 deletions(-=
)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/src/openvpn/event=2Ec b/src/openvpn/event=
=2Ec</span><br><span>index 60bcf74=2E=2E48ad23a 100644</span><br><span>--- =
a/src/openvpn/event=2Ec</span><br><span>+++ b/src/openvpn/event=2Ec</span><=
br><span>@@ -486,11 +486,6 @@</span><br><span> #endif</span><br><span> }</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if de=
fined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversio=
n&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static stru=
ct event_set *</span><br><span> we_init(int *maxevents, unsigned int flags)=
</span><br><span> {</span><br><span>@@ -519,27 +514,18 @@</span><br><span> =
    *maxevents =3D min_int(*maxevents, WSA_MAXIMUM_WAIT_EVENTS);</span><br>=
<span> </span><br><span>     /* Allocate space for Win32 event handles */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(w=
es-&gt;events, HANDLE, wes-&gt;capacity);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(wes-&gt;events, HANDLE, (size_t=
)wes-&gt;capacity);</span><br><span> </span><br><span>     /* Allocate spac=
e for event_set_return objects */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    ALLOC_ARRAY_CLEAR(wes-&gt;esr, struct event_set_return, wes=
-&gt;capacity);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ALLOC_ARRAY_CLEAR(wes-&gt;esr, struct event_set_return, (size_t)wes-&gt;cap=
acity);</span><br><span> </span><br><span>     dmsg(D_EVENT_WAIT, &quot;WE_=
INIT maxevents=3D%d capacity=3D%d&quot;, *maxevents, wes-&gt;capacity);</sp=
an><br><span> </span><br><span>     return (struct event_set *)wes;</span><=
br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span> #endif /* _WIN32 */</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC_=
_) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #if EPOLL</span><br><spa=
n> </span><br><span> struct ep_set</span><br><span>@@ -695,7 +681,7 @@</spa=
n><br><span>     /* allocate space for epoll_wait return */</span><br><span=
>     ASSERT(*maxevents &gt; 0);</span><br><span>     eps-&gt;maxevents =3D=
 *maxevents;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC=
_ARRAY_CLEAR(eps-&gt;events, struct epoll_event, eps-&gt;maxevents);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(eps-=
&gt;events, struct epoll_event, (size_t)eps-&gt;maxevents);</span><br><span=
> </span><br><span>     /* set epoll control fd */</span><br><span>     eps=
-&gt;epfd =3D fd;</span><br><span>@@ -905,10 +891,10 @@</span><br><span>   =
  pos-&gt;capacity =3D *maxevents;</span><br><span> </span><br><span>     /=
* Allocate space for pollfd structures to be passed to poll() */</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(pos-&gt;ev=
ents, struct pollfd, pos-&gt;capacity);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(pos-&gt;events, struct pollfd, (s=
ize_t)pos-&gt;capacity);</span><br><span> </span><br><span>     /* Allocate=
 space for event_set_return objects */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(pos-&gt;args, void *, pos-&gt;capaci=
ty);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY=
_CLEAR(pos-&gt;args, void *, (size_t)pos-&gt;capacity);</span><br><span> </=
span><br><span>     return (struct event_set *)pos;</span><br><span> }</spa=
n><br><span>@@ -1129,16 +1115,12 @@</span><br><span>     ses-&gt;capacity =
=3D SELECT_MAX_FDS;</span><br><span> </span><br><span>     /* Allocate spac=
e for event_set_return void * args */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(ses-&gt;args, void *, ses-&gt;capacit=
y);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_=
CLEAR(ses-&gt;args, void *, (size_t)ses-&gt;capacity);</span><br><span> </s=
pan><br><span>     return (struct event_set *)ses;</span><br><span> }</span=
><br><span> #endif /* SELECT */</span><br><span> </span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic po=
p</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static struct eve=
nt_set *</span><br><span> event_set_init_simple(int *maxevents, unsigned in=
t flags)</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail">change 2393</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:=
none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-B=
ranch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic852ce=
88ca2a25c00c317ee89cae38a6e977773e </div>
<div style=3D"display:none"> Gerr=
it-Change-Number: 2393 </div>
<div style=3D"display:none"> Gerrit-PatchSet:=
 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;op=
envpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--xiYGIgPzCgQ=--


--===============1028306923160474899==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1028306923160474899==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1028306923160474899==--

