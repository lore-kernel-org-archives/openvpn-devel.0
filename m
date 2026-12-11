Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7EE606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IjBJB3Er;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MWaOJJBN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EXA4FaWQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BlbnVhuY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=TyuMBP1KydbVW9G0XkWl7ro+dIXl4S8T6DQwL0z4CBY=; b=IjBJB3Er6xcNW7XkCQMtf/N9Ot
	wY7duJ+kWHgyxjBmrklwa7vX3qNVcJ2dMdBGKJSoO7eD9aXo4vk9HwLDgXQihWyVfR8EJhh9qEmHa
	A3w8eMYDR7JhcMf0HO/NuT3E05fMGt9cAeVdDDUvjWYl38yJU2MQJjisaYPOj8S1jxIs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2va-000000007Ud-0vev;
	Fri, 11 Dec 2026 15:52:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2vZ-000000007UX-0njE
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:52:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8aHyJQoYg7ELn9N+G6AsMSb9CbU4hBGQ01oJcYb1taI=; b=MWaOJJBNvvBMQ5DPnKaD3Z6Bhy
 NfwUqlT8Ii9v0Hnsu4KjtJQ+9OU1aPg0JRFOEgUmsrRxZxwue9eEF+pc5efscMWWiN+g7PSEwoY1V
 Tt/Z6zO6RJRScE5tYXsp5qBqBtdCH7r2NMwFCpjbsuJUS4FgWTuX1jV6KaKAwaqYbSNM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8aHyJQoYg7ELn9N+G6AsMSb9CbU4hBGQ01oJcYb1taI=; b=EXA4FaWQlXUN8uVL5WEmkYNNAA
 bgFQ95L2HaRhyj4se6mhoIYpyWxYwwdV+1gq8FWbHIqKNbckWkxF8wZn3lhz0jL3MuqUttBlY7pv2
 rd6eK5SKy7XegDAHiL/1Jcu4jZZcjoqBoe20Gs7uEVi2YTsd1IlBoj/f0yW0/HXJaYFY=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2vX-000000005Vu-226l for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:52:57 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so10783015e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797004369; x=1797609169; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8aHyJQoYg7ELn9N+G6AsMSb9CbU4hBGQ01oJcYb1taI=;
 b=BlbnVhuYthfQr80vvOv5wMHnJw5Wr6dnLllLzQ4Qy9cJ6f4tzhiG+L7gYEntbMG2Rx
 JV/zpmoWdO52MpGmNqC7T0bVMuMl/5wrBKDhcOK7na4bbZL+MMnwUed7gWOCV9udcj/l
 ag7Cu3pe4K1lZxY4fDZW9Kq+FAao5Ny/Pwbu3yvULH+uuPcIqpzpX2HR9dD02bPvt8F1
 OsY//kCObnztXxxqY5QW4rpmxtWJ4hGsdVkgU/3OBBKNxz7JoZtvMwW4PU2XUYGCmDH4
 fqGeLPgMLqYYOm1/P5N2Vh4Pr3vwBj2Ri4rswgeTBwicGZGHUttjGZbG7pFapbvscoAU
 HRtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004369; x=1797609169;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8aHyJQoYg7ELn9N+G6AsMSb9CbU4hBGQ01oJcYb1taI=;
 b=j/+JCwrABUMewntPdyxTT9hfnMja9RfudQFaxC2sRj7CK58I71BVVNUJh+S4vrW3Cd
 DXnOmmCIgXDjITlPfBJSn5nM2bWRS7MFFNtmp1TzsldAsKZO5QYwZVCwdCggFe9mI9oo
 /BzzcmQ08tsjd21EYjq78cVFsUHtIW2Lg68gm46Q/OqI2z46SWDd/hsUj9NKAWKeONs8
 hvivwoiB0uIXLNidWIpiqhfjVqbQCl8kUumFNLIXUm5Bf1m+n5UQwQW4egV77UheG7z3
 p2PMwlnAtoqJoxyZTKi2lltzY2bbvuFLsmhqTT+dp4W2O1pGmwB0/aaoZgZ/ibS8pQc/
 B4sw==
X-Gm-Message-State: APuU4Z+LH5wHhmSTNhWLI/Bzc9U+HkYDbKq/eGRSnEru7arSVKYpEZva
 q7FZLI6wlCYta3SYBSErgaeO1J9G5xCWuikYXXmzmb6ij2WPsbVd9avBtMADBRiubUb1HjDeVo6
 6UOizLjnUNaadAJldhTSOIBlGYccvfRz1Q0S5mzUwJ6h0rapYKExXmlCDH2Uov09NrZhYCeV+Gy
 ss6n21Rw==
X-Gm-Gg: AZFdTZc7nOij/Dl4mtfGkd2MOsFGohHYdxSsUQm3ZBCti3T/wvm14JjTes8X0gYCSZH
 2kbCJtQNOTowti/jYCKDVWKy0EssLQWqjJFEq0FFmghZwIfLg9sWxThvxlH5GLXOs2NQr0XZd9E
 Y/kSEPBr2uW5KPU1AjbK4JTRyyOigAuumBAgX1hDYfmlGUn6p7Bl7GiAVaP0KqISAkSNn9yOkD6
 yAqPt0Z1ojNUfWcDi7h8NZcoKoz7WKCi40iTrHC4077OARfmpuO0ENKBXgpqJMLnqFf6/u0p0ZM
 QzPwTZclLuJee+w09IGC1eXe9MBmB0QHADALTD5UXJeu7ckcF1aCJ9g3aqrXbpleCfkq96e5TN+
 p8WuLXjE5JHyXnOuEtzhe5JvK7roa2/26C0vr+A1e3rr94Vb0k0wdmv818Lki8c/SMpOMqvZBY7
 XL4QWWbV06qKWuSbKuLOpeAy9rL5LP5CJDM98H0ir837xmGco0k/yEYUKaHukd3i/dHvwKIGK4X
 mq5oHj/Rz+5borvOZ1O/3Osm7ixejZdTGXoiPTjc97wwyGh2Pns1parN6y2zzBhB3W8vsFwruKh
 ni14NrP63Q1OzvF1SeVTYNqT1KHgqpMSr652SggyPZPiASDx9po4o3yU6vHxUhNouSbdqlJEt78
 YCoMgKYfhhaqFd76fkYG0u+qPHwcvWxHo6BTQE6r653xHfbZGp3ECekHn+cDCt9pNQNneYb8fQd
 cy2eAWj0XwOmxm1E6iM6kbm3MBpt++IMJDZCt/
X-Received: by 2002:a05:600c:1d20:b0:4bc:1564:93f6 with SMTP id
 5b1f17b1804b1-4bc27a57759mr66070145e9.35.1797004368602; 
 Fri, 11 Dec 2026 07:52:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3430b730asm6170184f8f.57.2026.12.11.07.52.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:52:48 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:52:47 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
X-Gerrit-Change-Number: 2422
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2422?usp=email>
X-Gerrit-Commit: 38d71e7421e8bce31e672b653749455acee4396d
References: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk4ZmQzNTM2ZjBkNjU1OTEzMWIxYzZlOWIxOGE0ZGJhNzUwYmNiYjFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5d96b2f405590ab04cd436a5a2058fb1d12e6a32-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2vX-000000005Vu-226l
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3844260943321562988=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3844260943321562988==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rgXTjkWzlFk="; charset=UTF-8

--rgXTjkWzlFk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2422?usp=3Demail

to review the following change=2E
=


Change subject: push: Remove push_options wrapper function
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

push: Remove push_options=
 wrapper function

This was a very expensive and complex way to
write strin=
g_alloc=2E=2E=2E

This called make_extended_arg_array with an array
of size=
 1 (see "!p[2]" in "push" branch in options=2Ec)
which called "make_arg_arr=
ay(p[0], NULL, gc)" which
called "string_alloc(first, gc)"=2E So we can jus=
t
directly call string_alloc and save a lot of
complexity=2E

This might sl=
ightly change behavior for the case
when the string is longer than 255 char=
acters since
that was silently truncated by print_argv before=2E
It will no=
w survive this step=2E This is arguably a
bug fix=2E Other parts of the mac=
hinery should complain
(i=2Ee=2E parse_line)=2E

Change-Id: I8fd3536f0d6559=
131b1c6e9b18a4dba750bcbb1d
Signed-off-by: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
---
M src/openvpn/options=2Ec
M src/openvpn/push=2Ec
M src/openv=
pn/push=2Eh
3 files changed, 1 insertion(+), 11 deletions(-)



  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/22/2422/1

diff --g=
it a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index f3abd59=2E=2E2=
3226f0 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@=
@ -5726,7 +5726,7 @@
     else if (streq(p[0], "push") && p[1] && !p[2])
  =
   {
         VERIFY_PERMISSION(OPT_P_PUSH);
-        push_options(options,=
 &p[1], msglevel, &options->gc);
+        push_option(options, string_alloc=
(p[1], &options->gc), msglevel);
     }
     else if (streq(p[0], "push-res=
et") && !p[1])
     {
diff --git a/src/openvpn/push=2Ec b/src/openvpn/push=
=2Ec
index 274f652=2E=2E99cf4e0 100644
--- a/src/openvpn/push=2Ec
+++ b/src=
/openvpn/push=2Ec
@@ -978,14 +978,6 @@
     }
 }
 
-void
-push_options(stru=
ct options *o, char **p, msglvl_t msglevel, struct gc_arena *gc)
-{
-    co=
nst char **argv =3D make_extended_arg_array(p, false, gc);
-    const char =
*opt =3D print_argv(argv, gc, 0);
-    push_option(o, opt, msglevel);
-}
-
=
 static bool
 push_option_fmt(struct gc_arena *gc, struct push_list *push_l=
ist,
                 msglvl_t msglevel, const char *format, =2E=2E=2E)
dif=
f --git a/src/openvpn/push=2Eh b/src/openvpn/push=2Eh
index e08cd66=2E=2E4c=
2c637 100644
--- a/src/openvpn/push=2Eh
+++ b/src/openvpn/push=2Eh
@@ -111,=
8 +111,6 @@
 
 void push_option(struct options *o, const char *opt, msglvl_=
t msglevel);
 
-void push_options(struct options *o, char **p, msglvl_t msg=
level, struct gc_arena *gc);
-
 void push_reset(struct options *o);
 
 void=
 push_remove_option(struct options *o, const char *p);

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bc=
bb1d
Gerrit-Change-Number: 2422
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--rgXTjkWzlFk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">push: Remove push_options wrapper function<br><br>This was=
 a very expensive and complex way to<br>write string_alloc=2E=2E=2E<br><br>=
This called make_extended_arg_array with an array<br>of size 1 (see &quot;!=
p[2]&quot; in &quot;push&quot; branch in options=2Ec)<br>which called &quot=
;make_arg_array(p[0], NULL, gc)&quot; which<br>called &quot;string_alloc(fi=
rst, gc)&quot;=2E So we can just<br>directly call string_alloc and save a l=
ot of<br>complexity=2E<br><br>This might slightly change behavior for the c=
ase<br>when the string is longer than 255 characters since<br>that was sile=
ntly truncated by print_argv before=2E<br>It will now survive this step=2E =
This is arguably a<br>bug fix=2E Other parts of the machinery should compla=
in<br>(i=2Ee=2E parse_line)=2E<br><br>Change-Id: I8fd3536f0d6559131b1c6e9b1=
8a4dba750bcbb1d<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>---<br>M src/openvpn/options=2Ec<br>M src/openvpn/push=2Ec<br=
>M src/openvpn/push=2Eh<br>3 files changed, 1 insertion(+), 11 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/22/2422/1</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/=
src/openvpn/options=2Ec</span><br><span>index f3abd59=2E=2E23226f0 100644</=
span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/open=
vpn/options=2Ec</span><br><span>@@ -5726,7 +5726,7 @@</span><br><span>     =
else if (streq(p[0], &quot;push&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</s=
pan><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_PUSH)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        push_options=
(options, &amp;p[1], msglevel, &amp;options-&gt;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        push_option(options, string_alloc=
(p[1], &amp;options-&gt;gc), msglevel);</span><br><span>     }</span><br><s=
pan>     else if (streq(p[0], &quot;push-reset&quot;) &amp;&amp; !p[1])</sp=
an><br><span>     {</span><br><span>diff --git a/src/openvpn/push=2Ec b/src=
/openvpn/push=2Ec</span><br><span>index 274f652=2E=2E99cf4e0 100644</span><=
br><span>--- a/src/openvpn/push=2Ec</span><br><span>+++ b/src/openvpn/push=
=2Ec</span><br><span>@@ -978,14 +978,6 @@</span><br><span>     }</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-push_options=
(struct options *o, char **p, msglvl_t msglevel, struct gc_arena *gc)</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    const char **argv =3D make_extended_arg_arr=
ay(p, false, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
const char *opt =3D print_argv(argv, gc, 0);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    push_option(o, opt, msglevel);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span> static bool</span><br><span> push_option_=
fmt(struct gc_arena *gc, struct push_list *push_list,</span><br><span>     =
            msglvl_t msglevel, const char *format, =2E=2E=2E)</span><br><sp=
an>diff --git a/src/openvpn/push=2Eh b/src/openvpn/push=2Eh</span><br><span=
>index e08cd66=2E=2E4c2c637 100644</span><br><span>--- a/src/openvpn/push=
=2Eh</span><br><span>+++ b/src/openvpn/push=2Eh</span><br><span>@@ -111,8 +=
111,6 @@</span><br><span> </span><br><span> void push_option(struct options=
 *o, const char *opt, msglvl_t msglevel);</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-void push_options(struct options *o, =
char **p, msglvl_t msglevel, struct gc_arena *gc);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-</span><br><span> void push_reset(struct optio=
ns *o);</span><br><span> </span><br><span> void push_remove_option(struct o=
ptions *o, const char *p);</span><br></pre><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail">change 2422</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8fd=
3536f0d6559131b1c6e9b18a4dba750bcbb1d </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2422 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--rgXTjkWzlFk=--


--===============3844260943321562988==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3844260943321562988==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3844260943321562988==--

