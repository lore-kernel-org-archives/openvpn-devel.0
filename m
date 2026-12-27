Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047D0606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 12:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZQ+KM0bM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GB83g8TA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WsVWJKLM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KdAf6hJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DU7TOryDPfO7d4VzaXMHbviCbM3LFWSqV8sdwe8OJUQ=; b=ZQ+KM0bMi0g3gMp22F6Nvc6lxj
	GzEFGxouhRETNM9oofDuKJY8Z6kMHf1Q0ML3awoS/IozDf2NhCJNYX5/uuds964IzgtPRYZPqeYhI
	MzDj/M++FOCdFYrtqdtoH4/R71CdPYAlfuhWpjC1lHC5QzPlJjDw/Ki/5rRafcO0eSxc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhnAp-000000002Qw-2zOk;
	Sun, 27 Dec 2026 12:16:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhnAn-000000002Qn-1rp2
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 12:16:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LNwRlwtfrpeKpATL85/TbSglOKWwCsXNpEJ2ZGOZ5kM=; b=GB83g8TADqu9LVipyLwqjqd7Cm
 njHh8q0c/ZgJzWLFz5crIqF70o1RJxRdyhcTUsS/9WTcrX+pzeLFeNi3CIBfzUMYlHzJjjk/LeSfQ
 U2Hrtn4Jf0V+b9BobQnH1XSRsOWpS7YwWcT3uq+ZdgGnRqXB6Xfjhu23zsXj0CpK4Hwg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LNwRlwtfrpeKpATL85/TbSglOKWwCsXNpEJ2ZGOZ5kM=; b=WsVWJKLMyTqXKo8PEFEeoUqr0j
 wP1j/06538LkVw7f0G+bR0kGLyZE9GZ1G54mlM/yAct0lK5Ycf/5Jqf7lcYjpJCrLWeTMRFfvFktB
 hw6r2OoFpFFGryqGnp1gn61ueCBB53/l1H64BLDPm0uRp9rnkCtDFVl4UOyARoenWNiU=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhnAm-000000001ab-3UsH for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 12:16:25 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso4134809f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 04:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798373778; x=1798978578; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LNwRlwtfrpeKpATL85/TbSglOKWwCsXNpEJ2ZGOZ5kM=;
 b=KdAf6hJ8NYbjH9FVvZ6WWFfZut+6i7sWbSypAV0+X3WkKn41KdgGwiMurQ5uA9ehNX
 mXVxym+Jp7nhOls/WPaJJfKVLn6AAqBZ3RTjQ0afXrIQz1aMcFbQZKeT/i9ZWYc9tLUw
 V3ptn+6b908ENNq1qNssqFC3GTDoTgx5icYruyKzoQ7/+JoO5rVfhPc2SUVML5r2f46G
 5XzHDf7oIBvvQA4LAoeWkuIC2hvqMmv5TwO9fla52J86QqieXtfWwP5zt9/SZBx1EgkL
 zFOqh3mMIgK8/XeDNcF5jmjptd8EsgEg01/SOOBBoEhk4fsOcnpJ/0SACcFTLL8TN8t7
 1NBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798373778; x=1798978578;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LNwRlwtfrpeKpATL85/TbSglOKWwCsXNpEJ2ZGOZ5kM=;
 b=0lmjpxuJTCOXKu2l+W71oN8IKoJN6bvegsT9paIb/FOJ6eTrJqM9abJcnbE6vMlJtZ
 dt0CFb3kc6Q+gVd4cd3xj5K1P3b4kT8S/W42NhwfUIlt2LkAIPrFd+dQtDJPt/Rx8cuQ
 vpyB/jZcRqCDlLMjUSmu6MAINeUdQG2FwN5EblusLXOpGeeCJWoYGM5kGm6Z2ttqNa+L
 7dI+junwxb3nY5DCVOtj/f0b/im1xG8YtRkM3sPvwX7BKZ+a0kR/T6Rgqqd1OLmaOBaC
 QmpfawX09zEdE+8d0WqDryD8REo+LBOTR20dEQJZdwI5mcI32Y5sZ+p688kKwMCU4LXc
 NeAA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMLfi6dY6zSx251Tk66YV+F19iUt3Dvejhqfp3Ey90YMRC3CBta7+40bIXfeLrDKBgN3z5Q4cq4rsxUJKP@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGYM9CbEsX9t6NaxBB7lOmBNTNVlIawSrsbnsFUDSsfOexoZ4t6
 BhGwBaAzeV0U657Z+dnK5JX6KFQQbslOmNg8VGJyW8LosgNdwlvEhNODRsYelcXMIFxakBucDkV
 HAkCcqQKe7Qmke1rzvcU2gEpMdSpaAiWUIhzIQS3dq2U/bcSheGkPTlkPtzjPRLsH8WtdSdAIun
 zTavBKtQ==
X-Gm-Gg: AZFdTZfcB+zFBuFyknXV9+U+o0kD0u3DG5e7UhdpvLUS+SxHEB8NeBLDgJMMkrmr9F5
 qMJg7rtJHmxeZ9glVZXpI2AXIUYXMFSNTGkQnJfYAgsWz3EtAludppQabE0yhSXuOiWOi83uOgj
 BxFaXdJejeAKQLWUg5h9zY6Q0OPFNaRHbKhDWm4r9PoSL2BYqklZqId+AUl1M2l2d5Dg6IXu4bu
 1AXbvi8Xox3kgfBRdikb2Y9ksC1De2uUCAeVWx3EM3l7WZIfGnEldoCjxF0SPBNb+BJqvWlwwmb
 L1eUEtM+PslWVFsSl1LwZYMUCtQS2Z1JJDSuYT2F2PmfnSDvpJMVHaaVCxRnZvr4eoZH5AOZVU+
 LjtucqsdcPy0gV8pg5YGe6KJ9s3xFs/thPiKM6/L4lMSLzi72mhJnwbOEyqXam4uts0qxOBXaA5
 zzBaPJSJwI1HiIvae+Adbb/+LHkKu+2hK7MzvUI1lehyRI4ABeAgoYkJjzhJbWXvdmpq1Fo6n7/
 0m+TxNghcqvkSAZmHpbnm0MiiBu3R6l7y0g+SxRIOX4ugF+rn0mzIOdPrqJpRgQi/mcYi59eWmJ
 W0NkWChqYJ3Kq2xprrYNq4XFyIWjfCZSx/6968nxOJn24sZkiZDy8YC9XvRk8md2oSYPdZ0g4t2
 p8ztaQcvtQHDb918eILB4J4E87kJv2CKEAtZ+DDje0GUTfmlO/PDPxg6C/DySE+ctyB890wIvv6
 N09q6qEh50WL9xYFnQwLLVs+C6N2lyMmRjGFKz1LP2y/zpj/m2Eqvh2MQnXnk=
X-Received: by 2002:a05:6000:25c6:b0:4f1:5673:9c13 with SMTP id
 ffacd0b85a97d-4f156739f08mr12717615f8f.17.1798373778125; 
 Sun, 27 Dec 2026 04:16:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13f133095sm22358899f8f.14.2026.12.27.04.16.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:16:17 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 12:16:17 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226
X-Gerrit-Change-Number: 2478
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2478?usp=email>
X-Gerrit-Commit: 9b6d2e120e2d6fe0b5d5d6f292fb31c48005992f
In-Reply-To: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
References: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjA2OTE0MDAwLkkxM2E5MTYyMDc4NjlhODRiNjA5OTA5NDk3ZWI3MDkwNTE3ODI0MjI2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <12748cacef1c80a61ef4e08202dba46baec4607c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhnAm-000000001ab-3UsH
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Do not allow
 compress migrate to be pushed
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7531927417570436861=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7531927417570436861==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qBWyMPeksTI="; charset=UTF-8

--qBWyMPeksTI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2478?usp=3Demail )

Change subject: Do not allow compress migra=
te to be pushed
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Do not allow compress migrate to be pushed

This can clear the allow-c=
ompression setting which is not intended and
can force a client into decomp=
ressing compressed packets when it should
reject them=2E

Reported-By: just=
wild
GitHub: closes OpenVPN/openvpn#1210
Change-Id: I13a916207869a84b609909=
497eb7090517824226
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
Acked-b=
y: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2478
Message-Id: <20261225154707=2E27342-1-gert@gree=
nie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=
=2Esourceforge=2Enet/msg42923=2Ehtml
Signed-off-by: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file changed, 1 insertion(+=
), 0 deletions(-)




diff --git a/src/openvpn/options=2Ec b/src/openvpn/op=
tions=2Ec
index 68d8062=2E=2Efb71d92 100644
--- a/src/openvpn/options=2Ec
+=
++ b/src/openvpn/options=2Ec
@@ -6773,6 +6773,7 @@
         }
         else=
 if (streq(alg, "migrate"))
         {
+            VERIFY_PERMISSION(OPT_P=
_GENERAL);
             options->comp=2Ealg =3D COMP_ALG_UNDEF;
           =
  options->comp=2Eflags =3D COMP_F_MIGRATE;
         }

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: I13a916207869a84b609909497eb709051782422=
6
Gerrit-Change-Number: 2478
Gerrit-PatchSet: 3
Gerrit-Owner: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--qBWyMPeksTI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2478?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Do not allow compress migrate to b=
e pushed<br><br>This can clear the allow-compression setting which is not i=
ntended and<br>can force a client into decompressing compressed packets whe=
n it should<br>reject them=2E<br><br>Reported-By: justwild<br>GitHub: close=
s OpenVPN/openvpn#1210<br>Change-Id: I13a916207869a84b609909497eb7090517824=
226<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>Acked-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2478<br>Message-Id: &lt;20261225154707=2E27342=
-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/ope=
nvpn-devel@lists=2Esourceforge=2Enet/msg42923=2Ehtml<br>Signed-off-by: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options=2E=
c<br>1 file changed, 1 insertion(+), 0 deletions(-)<br><br></pre>
<pre styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff -=
-git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>in=
dex 68d8062=2E=2Efb71d92 100644</span><br><span>--- a/src/openvpn/options=
=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -6773=
,6 +6773,7 @@</span><br><span>         }</span><br><span>         else if (=
streq(alg, &quot;migrate&quot;))</span><br><span>         {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            VERIFY_PERMISSION(OPT_P=
_GENERAL);</span><br><span>             options-&gt;comp=2Ealg =3D COMP_ALG=
_UNDEF;</span><br><span>             options-&gt;comp=2Eflags =3D COMP_F_MI=
GRATE;</span><br><span>         }</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail">change 247=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"disp=
lay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerr=
it-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I13=
a916207869a84b609909497eb7090517824226 </div>
<div style=3D"display:none"> =
Gerrit-Change-Number: 2478 </div>
<div style=3D"display:none"> Gerrit-Patch=
Set: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>

</body></html>
--qBWyMPeksTI=--


--===============7531927417570436861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7531927417570436861==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7531927417570436861==--

