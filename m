Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271A1606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L9yO1pk+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CIG03P8D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LHQmuXtQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ecVvHLlu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bSBuZk3PEl/J6T8OeOUaDoCGizNyoSx2rEl5b9yAwaw=; b=L9yO1pk+LaQTTg0CV2axjE9FKY
	9ook62cuFbJakr9NoaajJndTjBaGq7gg3P61vVqMMNLzWWbuuWkyJTRNW03kV0IQhHz08cxtps59L
	j8WJ0vntN7qAFfHkD0yBO8tBacUDpagu1rDvWgyI5Dmo57AicEZPjL2SL4u6QXNKfmDU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmuB-000000002Lq-3YDx;
	Sun, 13 Dec 2026 16:58:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmuA-000000002Lj-1Hwx
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:58:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tRK8x2VcB2JL/tckVH77uIVOqcSFutqk70J5enxZscU=; b=CIG03P8Dp1nn8rg2/WfOHMmICh
 3lPap7ChBKPctyTe59XVz/HH/BAL37l1l1vj1jfyk3kXOnk/c/jpFUQTG424LRyjSFa1/4il+DwV+
 tN0tplUvKWSHYNqGeOX3tyEef+WHY/QPbKeGNKXH6Byq2uMptNAyabzYXpjzLp0XgCGI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tRK8x2VcB2JL/tckVH77uIVOqcSFutqk70J5enxZscU=; b=LHQmuXtQa3L25NYX/NbDK89gQN
 l/DZII+IRJJdxcTeIHREG7EHAQwjfevWCPknBkwgzr2APnkC+13/q4JvNmAw8hWvsrXURaNorfn1u
 gIgECvSqTUoeAn9oNsGb7Y1W04gFbXOJe9NsYAfvf2uYvhDfrG5l2mHGGUvShvx6Vppk=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmu8-000000005kE-3LBV for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:58:34 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so2714885e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797181106; x=1797785906; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tRK8x2VcB2JL/tckVH77uIVOqcSFutqk70J5enxZscU=;
 b=ecVvHLlue0OH/lY+a2qgVTkWOmHmS/QgIhnrWSjYhEg3ySahtrAQtL7pnDZgCvFSXf
 dzQl+6qtlEaGY0Oya208v+kEdFU6DgePtp1M5LwzhIdyvo8DYKz42YH0gACx6+3iPIOt
 3CZCcorsTxOZwF9eiseGo0cOPXkoI3cEWIlJfHbe2/v3DEM6rgRHocHYUmQlFx+3qE/g
 7BxV1a4r4PlyoSoJB6Jtcb/nM/pTKGJUpOMeJyPtAWmoUCgfgVcm9eC2Dx89x7L79YDa
 y5fOtvu8BFrZ/xM3V+MsBd3NcZy7mKdynOi6DS2SozHnJvTa27lACTCxHMY8LjOhDnUd
 ZdzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797181106; x=1797785906;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tRK8x2VcB2JL/tckVH77uIVOqcSFutqk70J5enxZscU=;
 b=VxzksBkfDZaw4OMKjpxzO/PLiwzDZcwMjPEabASWCpycjJTXpUiRZSQOToxOVN095f
 lR8UxPJ6xN/2/vUDi4rrK03lZe3c6CJbyST4E93BllZr1g7AwX21YEVbX66ivtwSkEn+
 SphRQKiURI4H+cFwk1q4yLHcHUBFq1UTdUoqO5/ao5jjYwovqESZgiRpFkieofYHrZqH
 UDoCvDcChSIPt/2VzB6Ku2s+E/cAAShjHcaIjMztVk8evVOfVjuWMXtoCYODaeb6aw7/
 +3/ozWwYZ8G3qBexrXqOnNfx03zq5B5BewTFiiYcRJWgo3tLleIDyKyDd4rmfeAMu1Vp
 yvcw==
X-Forwarded-Encrypted: i=1;
 AL+hErF8/RHcAvaWczJLD9VsivvEs4CK2cc3P8aMxzaQ/t4DTxS5LUm9pEhTn1Gly5FQ7KNMUxbZ1quoGFwXGoCr@lists.sourceforge.net
X-Gm-Message-State: APuU4Z82598ykMxw/pRcmeEbAJc0BJiw6q4CC2zt8jLO7NJc+If1nW5g
 Ecq7kyrsK8MO/9zcexfT2IEH9tr45QXcKgcE1evRYQFCj0YIP98OVd4gq72ztwr59kSBJlqA8Sw
 s6528K9tCIizsqX/WEkKYXwafHlgBe8RmtnesY04PJKwclvGeMY+AmJeG8FrUHTch4pCy
X-Gm-Gg: AZFdTZfNxqxrhoXtt/zHUlAMQnjXd5cK/p1HiFeWOHV/p8HvueudyGbmAr19S6b5/9k
 pSYVBLadp4T3Eh1W1hSsKoqjglZ3JNTZH3IrIxk1QwUhcC3DaNmJF+p1VbgGY7CaAWwxRUHpZeD
 3iPDMskVV6sZPbCYV96zHXZkG4Dk9O4ywhi9KW5VVhCE5T9ZdbH1v/8a4KVeN/jV+RMGkO7uL6e
 cF3UkTJcwP61Onpzr7+7JSApCZS6N+z9kNOPKK7lkxfPWmjD2sH9i8ofHbXep+423WK/cfn9RsO
 MvwOy9067jbChnyjyjbTxzi/jZB5y4L5ngmLScbVW3sAtmlyPlSHddXvy4LexnjQQDf8l8V5IdG
 l+22Vp8xWnyccG86MOz0FInxtERhU1G8jmHCS8SSnTQMTIeyB1sDTrYaGed/bVtII33tCrdPeg4
 gkmpukk4/CSVDmnmTDoQbCIECK/fB7vBqElXw03zaIGfaJuMdDF7vm7HU3ckZTqccDEcKrivyMC
 LHGZ6shabzg5hU2NWqXaVKTOb6qnCwyafCZ7YkCZ39z1R5ZBapqBbGuUwZ6z15cRXi84UmGa7Rx
 zSL1cP8AGGwT69ZXKUl72OnQcJqVp4nFDMy6qfW7rBTKSqYYmX3onw8DbI94c4I6OYrJXy/rOA1
 FIxMhTAy78CvVIVuOpWl/CgjMZmSCVXhjEJLzkiTM0jbN3R9ZWGLyZrO3OzfkCqh1unfbhCAhtq
 7qxa/YFSz9t3pWDa3svE4tOWX/VZFEoh3Chjai
X-Received: by 2002:a05:600c:3f16:b0:4bb:b7a7:8377 with SMTP id
 5b1f17b1804b1-4bc34d61726mr74906865e9.32.1797181106146; 
 Sun, 13 Dec 2026 08:58:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a79e417sm161627495e9.11.2026.12.13.08.58.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:58:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:58:25 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
X-Gerrit-Change-Number: 2422
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2422?usp=email>
X-Gerrit-Commit: 464b529cf0ace95855028c0e794e4c4aa5009358
In-Reply-To: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
References: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk4ZmQzNTM2ZjBkNjU1OTEzMWIxYzZlOWIxOGE0ZGJhNzUwYmNiYjFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb7ca4aaef6736e001673c9e0beae590d1e1ca6a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmu8-000000005kE-3LBV
Subject: [Openvpn-devel] [S] Change in openvpn[master]: push: Remove
 push_options wrapper function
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
Content-Type: multipart/mixed; boundary="===============9217444771987334019=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9217444771987334019==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L7cMIDSst8E="; charset=UTF-8

--L7cMIDSst8E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2422?usp=3Demail )

Change subject: push: Remove push_options w=
rapper function
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

push: Remove push_options wrapper function

This was a very expensive =
and complex way to
write string_alloc=2E=2E=2E

This called make_extended_a=
rg_array with an array
of size 1 (see "!p[2]" in "push" branch in options=
=2Ec)
which called "make_arg_array(p[0], NULL, gc)" which
called "string_al=
loc(first, gc)"=2E So we can just
directly call string_alloc and save a lot=
 of
complexity=2E

This might slightly change behavior for the case
when th=
e string is longer than 255 characters since
that was silently truncated by=
 print_argv before=2E
It will now survive this step=2E This is arguably a
b=
ug fix=2E Other parts of the machinery should complain
(i=2Ee=2E parse_line=
)=2E

Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
Signed-off-by: F=
rank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
22
Message-Id: <20261211232744=2E3963-1-gert@greenie=2Emuc=2Ede>
URL: https=
://lore=2Ekernel=2Eorg/openvpn-devel/20261211232744=2E3963-1-gert@greenie=
=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src=
/openvpn/options=2Ec
M src/openvpn/push=2Ec
M src/openvpn/push=2Eh
3 files =
changed, 1 insertion(+), 11 deletions(-)




diff --git a/src/openvpn/optio=
ns=2Ec b/src/openvpn/options=2Ec
index f3abd59=2E=2E23226f0 100644
--- a/sr=
c/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -5726,7 +5726,7 @@
 =
    else if (streq(p[0], "push") && p[1] && !p[2])
     {
         VERIFY_P=
ERMISSION(OPT_P_PUSH);
-        push_options(options, &p[1], msglevel, &opt=
ions->gc);
+        push_option(options, string_alloc(p[1], &options->gc), =
msglevel);
     }
     else if (streq(p[0], "push-reset") && !p[1])
     {
=
diff --git a/src/openvpn/push=2Ec b/src/openvpn/push=2Ec
index 274f652=2E=
=2E99cf4e0 100644
--- a/src/openvpn/push=2Ec
+++ b/src/openvpn/push=2Ec
@@ =
-978,14 +978,6 @@
     }
 }
 
-void
-push_options(struct options *o, char *=
*p, msglvl_t msglevel, struct gc_arena *gc)
-{
-    const char **argv =3D m=
ake_extended_arg_array(p, false, gc);
-    const char *opt =3D print_argv(a=
rgv, gc, 0);
-    push_option(o, opt, msglevel);
-}
-
 static bool
 push_op=
tion_fmt(struct gc_arena *gc, struct push_list *push_list,
                =
 msglvl_t msglevel, const char *format, =2E=2E=2E)
diff --git a/src/openvpn=
/push=2Eh b/src/openvpn/push=2Eh
index e08cd66=2E=2E4c2c637 100644
--- a/sr=
c/openvpn/push=2Eh
+++ b/src/openvpn/push=2Eh
@@ -111,8 +111,6 @@
 
 void p=
ush_option(struct options *o, const char *opt, msglvl_t msglevel);
 
-void =
push_options(struct options *o, char **p, msglvl_t msglevel, struct gc_aren=
a *gc);
-
 void push_reset(struct options *o);
 
 void push_remove_option(s=
truct options *o, const char *p);

-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2422?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
Gerrit-Change-Numbe=
r: 2422
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>

--L7cMIDSst8E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2422?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">push: Remove push_options wrapper =
function<br><br>This was a very expensive and complex way to<br>write strin=
g_alloc=2E=2E=2E<br><br>This called make_extended_arg_array with an array<b=
r>of size 1 (see &quot;!p[2]&quot; in &quot;push&quot; branch in options=2E=
c)<br>which called &quot;make_arg_array(p[0], NULL, gc)&quot; which<br>call=
ed &quot;string_alloc(first, gc)&quot;=2E So we can just<br>directly call s=
tring_alloc and save a lot of<br>complexity=2E<br><br>This might slightly c=
hange behavior for the case<br>when the string is longer than 255 character=
s since<br>that was silently truncated by print_argv before=2E<br>It will n=
ow survive this step=2E This is arguably a<br>bug fix=2E Other parts of the=
 machinery should complain<br>(i=2Ee=2E parse_line)=2E<br><br>Change-Id: I8=
fd3536f0d6559131b1c6e9b18a4dba750bcbb1d<br>Signed-off-by: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2422<br>Message-Id: &lt;20261211232744=2E3963-1-gert@greenie=2Emuc=2Ede&gt;=
<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261211232744=2E3963-1-=
gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt;<br>---<br>M src/openvpn/options=2Ec<br>M src/openvpn/push=2Ec<b=
r>M src/openvpn/push=2Eh<br>3 files changed, 1 insertion(+), 11 deletions(-=
)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/optio=
ns=2Ec</span><br><span>index f3abd59=2E=2E23226f0 100644</span><br><span>--=
- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</=
span><br><span>@@ -5726,7 +5726,7 @@</span><br><span>     else if (streq(p[=
0], &quot;push&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>   =
  {</span><br><span>         VERIFY_PERMISSION(OPT_P_PUSH);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        push_options(options, &amp;p[=
1], msglevel, &amp;options-&gt;gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        push_option(options, string_alloc(p[1], &amp;option=
s-&gt;gc), msglevel);</span><br><span>     }</span><br><span>     else if (=
streq(p[0], &quot;push-reset&quot;) &amp;&amp; !p[1])</span><br><span>     =
{</span><br><span>diff --git a/src/openvpn/push=2Ec b/src/openvpn/push=2Ec<=
/span><br><span>index 274f652=2E=2E99cf4e0 100644</span><br><span>--- a/src=
/openvpn/push=2Ec</span><br><span>+++ b/src/openvpn/push=2Ec</span><br><spa=
n>@@ -978,14 +978,6 @@</span><br><span>     }</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-push_options(struct options *o,=
 char **p, msglvl_t msglevel, struct gc_arena *gc)</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    const char **argv =3D make_extended_arg_array(p, false, gc);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char *opt =3D=
 print_argv(argv, gc, 0);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    push_option(o, opt, msglevel);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span> static bool</span><br><span> push_option_fmt(struct gc_arena=
 *gc, struct push_list *push_list,</span><br><span>                 msglvl_=
t msglevel, const char *format, =2E=2E=2E)</span><br><span>diff --git a/src=
/openvpn/push=2Eh b/src/openvpn/push=2Eh</span><br><span>index e08cd66=2E=
=2E4c2c637 100644</span><br><span>--- a/src/openvpn/push=2Eh</span><br><spa=
n>+++ b/src/openvpn/push=2Eh</span><br><span>@@ -111,8 +111,6 @@</span><br>=
<span> </span><br><span> void push_option(struct options *o, const char *op=
t, msglvl_t msglevel);</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-void push_options(struct options *o, char **p, msglvl_t =
msglevel, struct gc_arena *gc);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-</span><br><span> void push_reset(struct options *o);</span><br><=
span> </span><br><span> void push_remove_option(struct options *o, const ch=
ar *p);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2422?usp=3Demail">change 2422</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project=
: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
=
<div style=3D"display:none"> Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a=
4dba750bcbb1d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 242=
2 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--L7cMIDSst8E=--


--===============9217444771987334019==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9217444771987334019==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9217444771987334019==--

