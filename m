Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FC6606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fJEJun4Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DChwxJO4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jk0m+3CA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aWr39V4t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LzwTHOpRy5l3OeJhs8ysJVJx/1jFHT6zM0XqH2SE94Q=; b=fJEJun4ZmJbRsfVcUZIt75oT73
	u2vdiKcnWNpnV2wH6Uvamj+7x9QhKi9PoEuupUZd/4BR793fatyzrfAhBqiRBqD0zP7BObDI984aH
	ih0Ta/UTzDpMiU6U5OJBIvO/q+SC8OPXLdc6Fv75GBzFjCVLVmIasOm8KZRVDgaahfyw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmuA-000000003NC-0I5w;
	Sun, 13 Dec 2026 16:58:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmu9-000000003My-07LB
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:58:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=46SJjz45Ll7YrMFKxRt/MYiY8gZf/fzTaYG/WB4G/oc=; b=DChwxJO4m/a66SfvLZbXq7CYMA
 zQCmXPomOVCjFNkf/qv5aR5c4boE/9vQjy+9ZiGN/vYgCIQS1KvyjNkJZBqeIwY7CnNJ+xYYBOie1
 eFevpKDMqMFkADuS31XdetacG99q1JZ3Yd1X9T60p2wqav2VmOn6MxwcrBmEiPUEFJwY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=46SJjz45Ll7YrMFKxRt/MYiY8gZf/fzTaYG/WB4G/oc=; b=Jk0m+3CAARaAEJp5gOx1ubJBCX
 sW0ZqA+XbxbVCw+lF2qwlE/LQglM9LEP8nMf8D7sEfeFQvRQXXm2Hv1q4oEp7pxQbC8UwBm58A+49
 j3l2db+Wvfl87qH9d95k+/7yL1LqHGBh+GlngmvMP14cOvlrmLDb3TWWwQ4LJ0uQLIyc=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmu8-000000005k5-0dvg for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:58:32 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso20317025e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797181105; x=1797785905; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=46SJjz45Ll7YrMFKxRt/MYiY8gZf/fzTaYG/WB4G/oc=;
 b=aWr39V4tKSxfgmsdu6QOUOGOSuCwnoTy/3clCwLe4XctOovmwEAKFRpWHzLoP7PUYD
 WGikQKvQ7/4114pi51JUa73mHRNw6Zxmjb9ldrmNREYu9oU5x+9n0s8YVFrQV/8Zwxte
 Sf6p+FeXYv4FvcVb1eiZujRJBo17Nvv3pfqx8Cg+o2ql+kWw8wBVk0xxF3/P6aRwziL5
 FJLJXst6fw0ohVCtan1GMA0Cjfz4gmUZdT0dHW49YBRReaA/wSVgdmGoXql4wvvW/3bS
 qAOqndcLBZZEqv8FZAm/f+epRr42vMT/LSmFoz7zkwgyMPdzbHu2yoQcAfBU7h5N57tZ
 yQog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797181105; x=1797785905;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=46SJjz45Ll7YrMFKxRt/MYiY8gZf/fzTaYG/WB4G/oc=;
 b=gLQgQxreSgfLYHYDRsxKNvSnbUIvdDY5regidW4tmDsqQS5oDmkPkHPHLJKEgSVZnZ
 ctetL02VJwMo0GAW7vnM/SZ37Uy1waCgQJ6AW1lCpikDB8xUj3NxGqqHwVx5cTjDIANg
 iYbMYcrmN5a9JJ6UlwrTLzGF4ZCeusXnypIYtB1cakVLgzAQmndByRw6MYWlcwEdeZ8i
 vKRq4asKB5ZixaMWvqHzv1Tt3neCdiIX/YYWGvX61T3WGXhbg8fI7/FlqY5GyU3eG1LC
 7spaFIUDe4YnkfJZddSQwPczxDsw/ZOWPfnAvbsWHefOJ9gi4xAPn1nO5Vtv5Fs20C4w
 fYgg==
X-Gm-Message-State: APuU4Z/nQsUNOHCEfj59coaOeJD6dOPfkozB391d9wl7s5kB5cSnrlVW
 oWcXLhfn23DI++Hz4alSja+CM8j8VMCZtbbgI8zQsVCkg/PAbCo9aDXSV9TKxj1oxQV4Bz0/D/t
 JV9J4N15t/ECdXuNScVin6oikdiKBEMizo6zw6p0h4U6pe95Q8tDFAThneGrr7DvW7RpJ
X-Gm-Gg: AZFdTZfgThWujMiBoTrxr75O7f2YoxsVLGRs+Kxql59LoZ0vWuUYbc7tLKnD0XFa7o7
 Yikk9XUTzCS+WUqGYGebb8TdCeHKd/Zcuya1BmkBTvPaPR6Yziaykp2iWuKsRRszTEcwoxu2FPi
 qHXxIglNCCoY2N+Pvs8MQHXYCgvqanQpA8bIOsmOLyrH3tL73NdaTlCM5z8WYE5U+RV+edCEwkF
 4L/idDOkf/+bpLidID29cQzYYbs48+pmBRyeFhDYsunDxdA2qb4tJ4s7rFsh0EOSYvFHT38xL5a
 PvG8Z2s/oCUjyz0MbT38C0tfJojvfLX0844xlx3msyVUHPy6Da10HnegYs/Eg767SXa1XtNCgPc
 kkc1AHK8LStTDWTjSOIrEcGij2FvWAdpfUp4yotNBPra8vJky3kxQC4tMxRtO+/qM3Sb23o9T4j
 2un7aFWiNjVlfZDmLCMP1GGy2AfYMQHkX+So11ZAoB5s7EzjtzayYlQhNYDOmQ8h7Z/Aa0O5tnx
 W2MSnIFLnakED8v4aXSWUDox+rzT+lEX90uQ9mUCQNBTwkJc5DQ8jgezBCMufCcNWxSb64SN/ce
 b3W2bUuW10fZNv8uo1jCl404nHSeqcjRLCo5TGVCTlu73Qkb4SNg4ml7jgRQaH6znnhdQqFI+Ig
 RTdDToBcK2vK5g3HFWx/+2qDLBxSm1QZRXkLwCGkkEQCXZmruYLtommHg4wCNpK8hsw4uAcDbIY
 5Ul8MLN7G/UCJfIjVHQkjfbcKngfuT5fbSDXH/MA==
X-Received: by 2002:a05:600c:3b88:b0:4bb:e7b4:31e8 with SMTP id
 5b1f17b1804b1-4bc36786968mr83171575e9.0.1797181105478; 
 Sun, 13 Dec 2026 08:58:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2093d2sm5366909f8f.14.2026.12.13.08.58.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:58:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:58:23 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
X-Gerrit-Change-Number: 2422
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2422?usp=email>
X-Gerrit-Commit: 464b529cf0ace95855028c0e794e4c4aa5009358
In-Reply-To: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
References: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk4ZmQzNTM2ZjBkNjU1OTEzMWIxYzZlOWIxOGE0ZGJhNzUwYmNiYjFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb7ca4aaef6736e001673c9e0beae590d1e1ca6a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmu8-000000005k5-0dvg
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5248925674394552079=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5248925674394552079==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="G0WszwIyvO8="; charset=UTF-8

--G0WszwIyvO8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
422?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: push: Remove push_op=
tions wrapper function
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

push: Remove push_options wrapper function

This was a very expe=
nsive and complex way to
write string_alloc=2E=2E=2E

This called make_exte=
nded_arg_array with an array
of size 1 (see "!p[2]" in "push" branch in opt=
ions=2Ec)
which called "make_arg_array(p[0], NULL, gc)" which
called "strin=
g_alloc(first, gc)"=2E So we can just
directly call string_alloc and save a=
 lot of
complexity=2E

This might slightly change behavior for the case
whe=
n the string is longer than 255 characters since
that was silently truncate=
d by print_argv before=2E
It will now survive this step=2E This is arguably=
 a
bug fix=2E Other parts of the machinery should complain
(i=2Ee=2E parse_=
line)=2E

Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
Signed-off-b=
y: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2422
Message-Id: <20261211232744=2E3963-1-gert@greenie=2Emuc=2Ede>
URL: h=
ttps://lore=2Ekernel=2Eorg/openvpn-devel/20261211232744=2E3963-1-gert@green=
ie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M s=
rc/openvpn/options=2Ec
M src/openvpn/push=2Ec
M src/openvpn/push=2Eh
3 file=
s changed, 1 insertion(+), 11 deletions(-)


  git pull ssh://gerrit=2Eopen=
vpn=2Enet:29418/openvpn refs/changes/22/2422/3

diff --git a/src/openvpn/op=
tions=2Ec b/src/openvpn/options=2Ec
index f3abd59=2E=2E23226f0 100644
--- a=
/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -5726,7 +5726,7 @=
@
     else if (streq(p[0], "push") && p[1] && !p[2])
     {
         VERIF=
Y_PERMISSION(OPT_P_PUSH);
-        push_options(options, &p[1], msglevel, &=
options->gc);
+        push_option(options, string_alloc(p[1], &options->gc=
), msglevel);
     }
     else if (streq(p[0], "push-reset") && !p[1])
    =
 {
diff --git a/src/openvpn/push=2Ec b/src/openvpn/push=2Ec
index 274f652=
=2E=2E99cf4e0 100644
--- a/src/openvpn/push=2Ec
+++ b/src/openvpn/push=2Ec
=
@@ -978,14 +978,6 @@
     }
 }
 
-void
-push_options(struct options *o, cha=
r **p, msglvl_t msglevel, struct gc_arena *gc)
-{
-    const char **argv =
=3D make_extended_arg_array(p, false, gc);
-    const char *opt =3D print_a=
rgv(argv, gc, 0);
-    push_option(o, opt, msglevel);
-}
-
 static bool
 pu=
sh_option_fmt(struct gc_arena *gc, struct push_list *push_list,
           =
      msglvl_t msglevel, const char *format, =2E=2E=2E)
diff --git a/src/op=
envpn/push=2Eh b/src/openvpn/push=2Eh
index e08cd66=2E=2E4c2c637 100644
---=
 a/src/openvpn/push=2Eh
+++ b/src/openvpn/push=2Eh
@@ -111,8 +111,6 @@
 
 v=
oid push_option(struct options *o, const char *opt, msglvl_t msglevel);
 
-=
void push_options(struct options *o, char **p, msglvl_t msglevel, struct gc=
_arena *gc);
-
 void push_reset(struct options *o);
 
 void push_remove_opt=
ion(struct options *o, const char *p);

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
Gerrit-=
Change-Number: 2422
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--G0WszwIyvO8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2422?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">push: Remove push_options wrapper function<br><br>This was a very expen=
sive and complex way to<br>write string_alloc=2E=2E=2E<br><br>This called m=
ake_extended_arg_array with an array<br>of size 1 (see &quot;!p[2]&quot; in=
 &quot;push&quot; branch in options=2Ec)<br>which called &quot;make_arg_arr=
ay(p[0], NULL, gc)&quot; which<br>called &quot;string_alloc(first, gc)&quot=
;=2E So we can just<br>directly call string_alloc and save a lot of<br>comp=
lexity=2E<br><br>This might slightly change behavior for the case<br>when t=
he string is longer than 255 characters since<br>that was silently truncate=
d by print_argv before=2E<br>It will now survive this step=2E This is argua=
bly a<br>bug fix=2E Other parts of the machinery should complain<br>(i=2Ee=
=2E parse_line)=2E<br><br>Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcb=
b1d<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>=
Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422<br>Message-Id: &lt;202612112327=
44=2E3963-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg=
/openvpn-devel/20261211232744=2E3963-1-gert@greenie=2Emuc=2Ede<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
options=2Ec<br>M src/openvpn/push=2Ec<br>M src/openvpn/push=2Eh<br>3 files =
changed, 1 insertion(+), 11 deletions(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/22/2422/3</pre><p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><=
span>index f3abd59=2E=2E23226f0 100644</span><br><span>--- a/src/openvpn/op=
tions=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ =
-5726,7 +5726,7 @@</span><br><span>     else if (streq(p[0], &quot;push&quo=
t;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><spa=
n>         VERIFY_PERMISSION(OPT_P_PUSH);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        push_options(options, &amp;p[1], msglevel, &amp=
;options-&gt;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      push_option(options, string_alloc(p[1], &amp;options-&gt;gc), msgleve=
l);</span><br><span>     }</span><br><span>     else if (streq(p[0], &quot;=
push-reset&quot;) &amp;&amp; !p[1])</span><br><span>     {</span><br><span>=
diff --git a/src/openvpn/push=2Ec b/src/openvpn/push=2Ec</span><br><span>in=
dex 274f652=2E=2E99cf4e0 100644</span><br><span>--- a/src/openvpn/push=2Ec<=
/span><br><span>+++ b/src/openvpn/push=2Ec</span><br><span>@@ -978,14 +978,=
6 @@</span><br><span>     }</span><br><span> }</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-void</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-push_options(struct options *o, char **p, msglvl_=
t msglevel, struct gc_arena *gc)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const=
 char **argv =3D make_extended_arg_array(p, false, gc);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    const char *opt =3D print_argv(argv, =
gc, 0);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    push_optio=
n(o, opt, msglevel);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> sta=
tic bool</span><br><span> push_option_fmt(struct gc_arena *gc, struct push_=
list *push_list,</span><br><span>                 msglvl_t msglevel, const =
char *format, =2E=2E=2E)</span><br><span>diff --git a/src/openvpn/push=2Eh =
b/src/openvpn/push=2Eh</span><br><span>index e08cd66=2E=2E4c2c637 100644</s=
pan><br><span>--- a/src/openvpn/push=2Eh</span><br><span>+++ b/src/openvpn/=
push=2Eh</span><br><span>@@ -111,8 +111,6 @@</span><br><span> </span><br><s=
pan> void push_option(struct options *o, const char *opt, msglvl_t msglevel=
);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-v=
oid push_options(struct options *o, char **p, msglvl_t msglevel, struct gc_=
arena *gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span> void push_reset(struct options *o);</span><br><span> </span><br><sp=
an> void push_remove_option(struct options *o, const char *p);</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2422?usp=3Demail">change 2422</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2422?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2422 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--G0WszwIyvO8=--


--===============5248925674394552079==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5248925674394552079==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5248925674394552079==--

