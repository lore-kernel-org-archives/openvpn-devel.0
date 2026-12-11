Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C4B606A32F
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lmN+9VzK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KPE8UCWA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ltXKZaSv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UXWC0Tgy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bTfbhHB2xVK2HmojfZ/jrXbo8Ew0jtHR7uLw6DZ0j5U=; b=lmN+9VzKTKu5OKEv1JhCPFtqNp
	j8J5wcNywOds/wbs+8sassMq1CGpi07mV5zHqDYm1gLwo7IF+h+I0tZVS3r2aQ4U5FBA6eABSb/5U
	hYj2sRSDIc1+0kKpJOqF65p2rQ+PcXra4FN1lTC1K2nmz2VoCzGgSTx2w+EUBq0ZlGaY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2nd-0000000047l-0fYI;
	Fri, 11 Dec 2026 15:44:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2nZ-0000000047Z-2NFm
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:44:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V2U337UmOeXe0LWeMfc8p9sU2llLaf5cZO/fGoUJytE=; b=KPE8UCWA2rrvZNW7WKefIZ1MOY
 R4IaHlIdFSTD3/j4bbxqtpry2N0pGxUIcqSF60OV+y+VgaibhN3dQWelTUo/rfFdV5ToYjLlno1N1
 o1lbma8gtTzvznMMZCGdnM/N+J4pr6PHg7NmX1GLIk8NIjxf3GSzyolwLIjRfCAz98eM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V2U337UmOeXe0LWeMfc8p9sU2llLaf5cZO/fGoUJytE=; b=ltXKZaSvYzvBTxbF+HzBiSrOqq
 AZDgpL6tPeAirhDGkhsebo0IaGz+QB3YcEPPYV02Knh0HJ9WZBaDyIL3+51m4rKMdZq7nCBYiRyUN
 8Je8xGvUuvbucsMnCZ5vF5+74euFEPTzn0frq1dBbOCeeWgcVDQcDGInCEPgKcNqyduE=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2nQ-000000005L9-3DJQ for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:44:36 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc22955e6cso11363805e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797003866; x=1797608666; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=V2U337UmOeXe0LWeMfc8p9sU2llLaf5cZO/fGoUJytE=;
 b=UXWC0TgyWXMw0AhWPExjdwfLJ5cG4ZYzSVDNpb+8wZfdlniC+MkAr40Jxj7ORRwZiD
 6Zib3J5ussCDA3fn8UA6PYolDRhxlusRehGG45I2i7SdN2i++IKfo9senVRQ3kv8WV3K
 KpXGGEwy1u8zcc27JL0RrtMTJqWKQG5laJ3zwCn+tdTZj3p6ACNPRqgg48OgRDB5q36+
 bTGqPUDBbA3NpQyp8XqCnzNOTfv2QR+UcUa5Ln3WKD3Q89k7HxucA49g//1H1St5JC0+
 Nm+BbC8fgdZD8l3HEClAoOgpWbVe9XCmgoG7wvXCLUk56KtzFu1rccAzxy/M//7OAIHo
 O/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797003866; x=1797608666;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=V2U337UmOeXe0LWeMfc8p9sU2llLaf5cZO/fGoUJytE=;
 b=GjxK4apjsM5QIVu6ZNNKwvpNfkBggx/mmRsebIDz/UdzrQjrJA5r9mJpGNDYuwgdt+
 f+N/oQSMgUJyHgaInb+CIirlp8IvApxilTngDVly/hxoW9SL/q5HLSZsO9PjTPwBWiYZ
 k0kroqNS744JdndZurgc1k3FLv/8iwpUaaHBGnN6hm0x6oov+V0Sml8HTkPgkYN/nrB2
 xrA03txllArc2MnlvU0cxsW4jOZUU4bZjt98y1FdaKSQIqVn+vtJPzFxKLyB4tLp8XT5
 xTmwkrhj87nYrcR3pqmKYJ/WvWPFAIZ53RMnBqkVG2wzJhVjQVnHe3ftZhbaenX9fosq
 VFiw==
X-Gm-Message-State: APuU4Z/kDlEneiMHVpSZMkRP+jAOrEmnaP7g4sR9DQX7UtlLQvywOf1f
 dSCAyc1WHnlsHwKPUSntt9XMVmM6nCiGmdB+O7DCNPHUjXxFxyy2XZ9YCMVOECGsls+cQRkqpwx
 ObgEMPNWFV/KGip4RZfUAk2H+s/ibODMU6ouKRVoVtl4k9o2W8D0MLJVn4BQ4dpJ4IjVH
X-Gm-Gg: AZFdTZdAexYt3lHdQ5zHzKkQOfmgJ4ztlrOqOKjwQHJzmRxpXJeUWOdr0XLmqUL0+0q
 oMGGZymXoiiLfD7oy1q2SvmW0OBfolVXePQFj6vwAv2u7ZnH0LUcw+SHPLBRlqfef/CKbIMRKCo
 Tw0JhR4rhNzbeQDZpnHwn+O2qNWu+CtreEi9PKGVv4KO1hGyiMfEAQIsrmeJ4zpkKwsVOKD13AO
 MUDdPMc60Z8yi1VpEWYmu2Yt5d7PGxBoiPMVW7WStsgjWy3BYLWtuOpK85dwW80zFqj7o+JPUX+
 5LvO58KBWOldsPaghHTYRaIXnFEdI7UeHR7pp9ONbRSTsrApPgnXqcZ/K7YRdEceXt7Fxn2QjS3
 wGsxOMH3l8HUmnDgtvMIcEZZgHCbUGXjp1fYagz+rgj3t1gqYH/Q+a5kk8Xt77XK8C0vJnU68zv
 vGnFVI+WTX3ak5AdWnauSMDWV7XgPe4I/CwZx8V21DgQadeWLdTgBNmPmRVMGdreujnQenqCHL4
 WQXJXxXYjfTOgjGkIWBSPgelQeORiW6OPKyDHKRJybF3S4vBcpAD8XDZ7JGbnCUQM0DcCocDutC
 9JQeYc6+Cal4d7VkrOlTCVqRIQ0spmpAC6yoAzE4Lv9hBFwK/XJAbDHPAObW3ns/1I8XaEv3EGj
 erTnSa/vcbwClHAhafgCNlPppgkMiGsNCsoTzX4px3Ti4dTbAvJhOi3bIGz0AeH/hfSP2ncC5c2
 TkMSIhX+ndgOMmTFUHKT21rqrJOrcBbWWFJgpA
X-Received: by 2002:a05:600c:3490:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bc27a49b61mr65883665e9.31.1797003865980; 
 Fri, 11 Dec 2026 07:44:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3430ba3eesm6054503f8f.59.2026.12.11.07.44.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:44:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:44:24 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
X-Gerrit-Change-Number: 2393
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2393?usp=email>
X-Gerrit-Commit: 21fa5667101956f4d18bd837ecdcb8a1ab0e1e67
In-Reply-To: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
References: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkljODUyY2U4OGNhMmEyNWMwMGMzMTdlZTg5Y2FlMzhhNmU5Nzc3NzNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5b4690bc79ee337febc7a77bce407a134faf2740-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2nQ-000000005L9-3DJQ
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3060485329940072319=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3060485329940072319==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="alfzDKi2w6Q="; charset=UTF-8

--alfzDKi2w6Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
393?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: event: Avoid sign co=
nversion warnings related to ALLOC_ARRAY_CLEAR
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

event: Avoid sign conversion warnings re=
lated to ALLOC_ARRAY_CLEAR

capacity is int, changing that is a big change =
without
much upside=2E We already make sure that everything is
positive=2E =
So just cast it when used as last argument
to ALLOC_ARRAY_CLEAR and be done=
 with it=2E

Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
Signed-of=
f-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2393
Message-Id: <20261207215143=2E23214-1-gert@greenie=2Emuc=2Ede>
UR=
L: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet=
/msg42544=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/openvpn/event=2Ec
1 file changed, 6 insertions(+), 24 deletions(-)


=
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/93/2393/=
3

diff --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec
index 60bcf74=
=2E=2E48ad23a 100644
--- a/src/openvpn/event=2Ec
+++ b/src/openvpn/event=2E=
c
@@ -486,11 +486,6 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__cla=
ng__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-=
conversion"
-#endif
-
 static struct event_set *
 we_init(int *maxevents, u=
nsigned int flags)
 {
@@ -519,27 +514,18 @@
     *maxevents =3D min_int(*ma=
xevents, WSA_MAXIMUM_WAIT_EVENTS);
 
     /* Allocate space for Win32 event=
 handles */
-    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, wes->capacity);
+  =
  ALLOC_ARRAY_CLEAR(wes->events, HANDLE, (size_t)wes->capacity);
 
     /* =
Allocate space for event_set_return objects */
-    ALLOC_ARRAY_CLEAR(wes->=
esr, struct event_set_return, wes->capacity);
+    ALLOC_ARRAY_CLEAR(wes->e=
sr, struct event_set_return, (size_t)wes->capacity);
 
     dmsg(D_EVENT_WA=
IT, "WE_INIT maxevents=3D%d capacity=3D%d", *maxevents, wes->capacity);
 
 =
    return (struct event_set *)wes;
 }
 
-#if defined(__GNUC__) || defined(=
__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif /* _WIN32 */
 
-#i=
f defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pr=
agma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 #if EPOLL
 
 str=
uct ep_set
@@ -695,7 +681,7 @@
     /* allocate space for epoll_wait return=
 */
     ASSERT(*maxevents > 0);
     eps->maxevents =3D *maxevents;
-    A=
LLOC_ARRAY_CLEAR(eps->events, struct epoll_event, eps->maxevents);
+    ALL=
OC_ARRAY_CLEAR(eps->events, struct epoll_event, (size_t)eps->maxevents);
 
=
     /* set epoll control fd */
     eps->epfd =3D fd;
@@ -905,10 +891,10 @=
@
     pos->capacity =3D *maxevents;
 
     /* Allocate space for pollfd st=
ructures to be passed to poll() */
-    ALLOC_ARRAY_CLEAR(pos->events, stru=
ct pollfd, pos->capacity);
+    ALLOC_ARRAY_CLEAR(pos->events, struct pollf=
d, (size_t)pos->capacity);
 
     /* Allocate space for event_set_return ob=
jects */
-    ALLOC_ARRAY_CLEAR(pos->args, void *, pos->capacity);
+    ALL=
OC_ARRAY_CLEAR(pos->args, void *, (size_t)pos->capacity);
 
     return (st=
ruct event_set *)pos;
 }
@@ -1129,16 +1115,12 @@
     ses->capacity =3D SEL=
ECT_MAX_FDS;
 
     /* Allocate space for event_set_return void * args */
-=
    ALLOC_ARRAY_CLEAR(ses->args, void *, ses->capacity);
+    ALLOC_ARRAY_C=
LEAR(ses->args, void *, (size_t)ses->capacity);
 
     return (struct event=
_set *)ses;
 }
 #endif /* SELECT */
 
-#if defined(__GNUC__) || defined(__c=
lang__)
-#pragma GCC diagnostic pop
-#endif
-
 static struct event_set *
 e=
vent_set_init_simple(int *maxevents, unsigned int flags)
 {

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae3=
8a6e977773e
Gerrit-Change-Number: 2393
Gerrit-PatchSet: 3
Gerrit-Owner: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>

--alfzDKi2w6Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2393?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">event: Avoid sign conversion warnings related to ALLOC_ARRAY_CLEAR<br><=
br>capacity is int, changing that is a big change without<br>much upside=2E=
 We already make sure that everything is<br>positive=2E So just cast it whe=
n used as last argument<br>to ALLOC_ARRAY_CLEAR and be done with it=2E<br><=
br>Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e<br>Signed-off-by: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2393<br>Message-Id: &lt;20261207215143=2E23214-1-gert@green=
ie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@li=
sts=2Esourceforge=2Enet/msg42544=2Ehtml<br>Signed-off-by: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/event=2Ec<br>1 file cha=
nged, 6 insertions(+), 24 deletions(-)<br><br></pre><pre class=3D"blocks" s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/93/2393/3</pre><pre=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>d=
iff --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec</span><br><span>i=
ndex 60bcf74=2E=2E48ad23a 100644</span><br><span>--- a/src/openvpn/event=2E=
c</span><br><span>+++ b/src/openvpn/event=2Ec</span><br><span>@@ -486,11 +4=
86,6 @@</span><br><span> #endif</span><br><span> }</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || def=
ined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragm=
a GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span> static struct event_set *</span><=
br><span> we_init(int *maxevents, unsigned int flags)</span><br><span> {</s=
pan><br><span>@@ -519,27 +514,18 @@</span><br><span>     *maxevents =3D min=
_int(*maxevents, WSA_MAXIMUM_WAIT_EVENTS);</span><br><span> </span><br><spa=
n>     /* Allocate space for Win32 event handles */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(wes-&gt;events, HANDL=
E, wes-&gt;capacity);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ALLOC_ARRAY_CLEAR(wes-&gt;events, HANDLE, (size_t)wes-&gt;capacity);<=
/span><br><span> </span><br><span>     /* Allocate space for event_set_retu=
rn objects */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLO=
C_ARRAY_CLEAR(wes-&gt;esr, struct event_set_return, wes-&gt;capacity);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(we=
s-&gt;esr, struct event_set_return, (size_t)wes-&gt;capacity);</span><br><s=
pan> </span><br><span>     dmsg(D_EVENT_WAIT, &quot;WE_INIT maxevents=3D%d =
capacity=3D%d&quot;, *maxevents, wes-&gt;capacity);</span><br><span> </span=
><br><span>     return (struct event_set *)wes;</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(=
__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
</span><br><span> #endif /* _WIN32 */</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang_=
_)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnos=
tic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC d=
iagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-</span><br><span> #if EPOLL</span><br><span> </span><br><span> s=
truct ep_set</span><br><span>@@ -695,7 +681,7 @@</span><br><span>     /* al=
locate space for epoll_wait return */</span><br><span>     ASSERT(*maxevent=
s &gt; 0);</span><br><span>     eps-&gt;maxevents =3D *maxevents;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(eps-&gt;e=
vents, struct epoll_event, eps-&gt;maxevents);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(eps-&gt;events, struct epo=
ll_event, (size_t)eps-&gt;maxevents);</span><br><span> </span><br><span>   =
  /* set epoll control fd */</span><br><span>     eps-&gt;epfd =3D fd;</spa=
n><br><span>@@ -905,10 +891,10 @@</span><br><span>     pos-&gt;capacity =3D=
 *maxevents;</span><br><span> </span><br><span>     /* Allocate space for p=
ollfd structures to be passed to poll() */</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(pos-&gt;events, struct pollfd, p=
os-&gt;capacity);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  ALLOC_ARRAY_CLEAR(pos-&gt;events, struct pollfd, (size_t)pos-&gt;capacity=
);</span><br><span> </span><br><span>     /* Allocate space for event_set_r=
eturn objects */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    A=
LLOC_ARRAY_CLEAR(pos-&gt;args, void *, pos-&gt;capacity);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(pos-&gt;args, v=
oid *, (size_t)pos-&gt;capacity);</span><br><span> </span><br><span>     re=
turn (struct event_set *)pos;</span><br><span> }</span><br><span>@@ -1129,1=
6 +1115,12 @@</span><br><span>     ses-&gt;capacity =3D SELECT_MAX_FDS;</sp=
an><br><span> </span><br><span>     /* Allocate space for event_set_return =
void * args */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALL=
OC_ARRAY_CLEAR(ses-&gt;args, void *, ses-&gt;capacity);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(ses-&gt;args, voi=
d *, (size_t)ses-&gt;capacity);</span><br><span> </span><br><span>     retu=
rn (struct event_set *)ses;</span><br><span> }</span><br><span> #endif /* S=
ELECT */</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> static struct event_set *</span><br><spa=
n> event_set_init_simple(int *maxevents, unsigned int flags)</span><br><spa=
n> {</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2393?usp=3Demail">change 2393</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee8=
9cae38a6e977773e </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2393 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--alfzDKi2w6Q=--


--===============3060485329940072319==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3060485329940072319==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3060485329940072319==--

