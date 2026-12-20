Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E491606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PqsurdU+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dMWpmmhQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jwextgqS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q/IYjgt0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WjO6WEOPsucNy/5caB2VNR6Ejmg7ekZlBOTxAfeUGrc=; b=PqsurdU+qpKsIlHjQUeAKbrJSG
	FRiVMo1VsG4/dtv+kwdD0ZeF39D+czXeCPWa33QTeiYddlZ4i/zBPMbwARORTnPbyw5ifozNHvXxM
	OkqJ2slIApEXot8GX6Y1oSOD6uYd9sf/YxmT5OXWfKHJplcSpOMKUOJetfXMnyaz+4Rk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGxO-000000008Qw-40et;
	Sun, 20 Dec 2026 13:28:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGxN-000000008Qq-3qbv
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:28:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CgK411ZWJafJ0E4xt7U9X7xFRzO6wVK4g2x+1EVK3NU=; b=dMWpmmhQ40QMyL6ZeuiHjKmOPI
 BU4OYhTLKakrJdBnQ0C14MMJehbuMdp9Gh2+DHnBMU6JzD5w1vW1Jr/kTGdeLO1f43umadRrOiWPr
 KQCc7AB2g7CI5BdCj6wL+FDpTbXaez6XQcG9msBEpM7NZU1L+jfhv+KRLwZ2LLj5msw0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CgK411ZWJafJ0E4xt7U9X7xFRzO6wVK4g2x+1EVK3NU=; b=jwextgqSF+K7dNXMgbj1e6MU4o
 79QecEBStxvPUhoOR36QIn88W0CXjhiYuSer/CB8GOICF9kdwSBT4TK7nM3yjdZ6s2hvOOWoTd8cC
 +NctnBEtSYQDXRjGmzYo6MCB2Qyz7PXviVoDxuDV3wotl7T8p/RrvgBea05ypGclZur0=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGxM-000000001vA-2f0U for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:28:09 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so23967385e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 05:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797773282; x=1798378082; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CgK411ZWJafJ0E4xt7U9X7xFRzO6wVK4g2x+1EVK3NU=;
 b=Q/IYjgt0NOjGo8RLyvl/+woaC5qYzCyvzbuht/+/ing3wu2rd50cV+hZLw9aRc4iFe
 4HkaCMi04o783uIq3tPSIZkEGMc1cvVpWUxapmuHfsxFuvkEnBftiAEPRGmIK394kDbR
 9PUhamOVn/Og+dn3lHxLj+0/AP3bljCSB1JGH4/UzWcQK7/EJWuAS6jukau0gUySSGRv
 yHaLRPwN1ZSGT51bwAI1Sk4a3aD64Fn/rN/J01RGVIwGinPgHsSi/cDH2y3uA0izFw2+
 g0r3MOUPQKyNduxTW9YTsN2ehtqom6va+pHA12icCmF+4v0GQuKVhYYayjsgZuzCYmKK
 Q80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773282; x=1798378082;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CgK411ZWJafJ0E4xt7U9X7xFRzO6wVK4g2x+1EVK3NU=;
 b=mP3U9XhUNcMW+8aF+2QabT/SFmUKwe0XXuoCIgFBi050j1tlia4PnfkVqJso++nL1a
 5F337G7wHbGOdny0YLooKNXwNc7Rzj0jqnF1FLVXKp+ayjV5o63YjDb8M8UcPzmlalUT
 NlhYV2V3HIsO37dH7lpCoaxJkA8Jg6liSJsGE4YlglzRPHiQXk5HqdwX04gP43rpI4yZ
 4LHnuUlCvAA1VQv8rT8hH1InEYx96dayFBA3GWl6IsqthNBrh4KKP4mDbI7+ANpUcVhP
 y7IPs5ftNqRFYw1EpjL1lC6SvUHnxqmRwwI3eGAhUwtWgwcr8rgGOHAwt1k2VGrSpTgc
 zRbQ==
X-Gm-Message-State: AB4q+uE0ZIQJRllAmV3VLwP5DOASKcgGGVWvgge3UjOfDou1fPvgynze
 RTfUTHeTB7dp03NLtu16gwuBUP/NNg3yOr4TckIorKO334xJV5mMCoSkqiHBNgqPnKv5/pC1bRe
 /4AaVQrAARxvqVEkmoXMuRIQnq+hMUwY1pzWnmM3yjtcGnVT7CLIm/4esrZTbV11TmfN9
X-Gm-Gg: AZFdTZeyZebwT1rU0Gm3xE7zDc8iXz2OZz2Gc9fYzLRh1xhP5X1y2KP4NYlYNV35Q5d
 UT71OHRR6VdvkRwzps6hGH5gVSh+mDhfkItHYezflKCm7Q+lqcoXi3Nuq9TQa35Z6vqTpw97e+j
 17hV/B1tugkZVFPVeQjl4XEbgurRTTh5pnpXt97dC2j3oefavrVPSapQGcLnHYi+BYMtFxyhmg/
 z72bNit5RzNUa19EIfKMUKOn+7cNpLlBL1VyOwVLLK6lGMfK82e/EvLwaw0OgM2IkIUCulv06og
 1slg9fU3Cf0Nx2uQWCGyQARbkELY8O7On/gX2miTOEBcybJA00XAYt2UdbYH0M3rMeEPHqIyy6R
 +wjXGpcIeGcy9UpZXaNoVU6qfAKnELQeXisQTD1jOaq3qLvjTu7Couv4RtiyJAp08bVm8KXWG6K
 6i1hDupnGHuH5nKeg4ijOmFtF1qDx4GRzp2CpY/xirwmWwhJOx2cOSDPxmH0X+zC5p/Xa58p9lu
 EziQy7gJCr04Fkc8ry0EKrKG3FhXLc6XZc6Q5mpDQ1PwMRweB7U6SqvD+ZCRLaJZhvfCVGyy6Uo
 RdDk/O0EPGclDiruB34AFeuJCgVDweyolsnG9jpIG+X60I4W8QdDnILzGL1A3FCSPtt7LdrQ2Fz
 iVcaZMin/05tpqKgVpS+N2Pse8gZy5Vdc9BjQBhk0ztsFV54O+WDD+fdKC9FjZjrdenqSAq68up
 CaUIZAxorVuMZvNTvzw1XcQF6joCU+lImH/FLFpxVWUNfTTQ5UZlgOh4a8DdU=
X-Received: by 2002:a05:600c:83c8:b0:4bd:8bad:b53a with SMTP id
 5b1f17b1804b1-4bdb2734044mr75784435e9.2.1797773281922; 
 Sun, 20 Dec 2026 05:28:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm8850373f8f.30.2026.12.20.05.28.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:28:01 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 13:28:00 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
X-Gerrit-Change-Number: 2095
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2095?usp=email>
X-Gerrit-Commit: 01d752b867caa8b2fe9537d7fdeb04f9162c3984
In-Reply-To: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
References: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNjQxNzcyMDAwLkllY2RmOGM3OWIyYTNhYWJmMjY0NzZjN2EzNmM0YjEzMmZjZWY5ZTQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <20c350f191a8003706f935d080c76803285d8f80-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGxM-000000001vA-2f0U
Subject: [Openvpn-devel] [S] Change in openvpn[master]: init: simplify
 management_callback_send_cc_message()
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
Content-Type: multipart/mixed; boundary="===============6836627506850148864=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6836627506850148864==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QE5jB3r9h6U="; charset=UTF-8

--QE5jB3r9h6U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#5) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2095?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: init: simplify management=
_callback_send_cc_message()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

init: simplify management_callback_send_cc_message()

Form=
at into a PUSH_BUNDLE_SIZE stack buffer with a single
checked_snprintf(), w=
hich fails on truncation, and drop the separate
length calculation and the =
gc arena=2E The size limit is unchanged=2E

Change-Id: Iecdf8c79b2a3aabf264=
76c7a36c4b132fcef9e45
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg=
>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2095
Message-Id: <20261218182611=2E19388-1-g=
ert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1218182611=2E19388-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
---
M src/openvpn/init=2Ec
1 file changed, 5 insert=
ions(+), 18 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/95/2095/5

diff --git a/src/openvpn/init=2Ec b/src/openv=
pn/init=2Ec
index 49fcaf6=2E=2Efdb26ab 100644
--- a/src/openvpn/init=2Ec
++=
+ b/src/openvpn/init=2Ec
@@ -299,27 +299,14 @@
 management_callback_send_cc=
_message(void *arg, const char *command, const char *parameters)
 {
     st=
ruct context *c =3D (struct context *)arg;
-    size_t len =3D strlen(comma=
nd) + 1;
-    if (parameters)
-    {
-        len +=3D 1 + strlen(parameter=
s);
-    }
-    if (len > PUSH_BUNDLE_SIZE)
+    char cc_string[PUSH_BUNDLE=
_SIZE];
+
+    if (!checked_snprintf(cc_string, sizeof(cc_string), "%s%s%s"=
, command,
+                          parameters ? "," : "", parameters ? p=
arameters : ""))
     {
         return false;
     }
-
-    struct gc_aren=
a gc =3D gc_new();
-    struct buffer buf =3D alloc_buf_gc(len, &gc);
-    =
ASSERT(buf_printf(&buf, "%s", command));
-    if (parameters)
-    {
-     =
   ASSERT(buf_printf(&buf, ",%s", parameters));
-    }
-    bool status =3D=
 send_control_channel_string(c, BSTR(&buf), D_PUSH);
-
-    gc_free(&gc);
-=
    return status;
+    return send_control_channel_string(c, cc_string, D_=
PUSH);
 }
 
 static unsigned int

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2095?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
Gerrit-Change-N=
umber: 2095
Gerrit-PatchSet: 5
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>

--QE5jB3r9h6U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #5</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2095?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">ini=
t: simplify management_callback_send_cc_message()<br><br>Format into a PUSH=
_BUNDLE_SIZE stack buffer with a single<br>checked_snprintf(), which fails =
on truncation, and drop the separate<br>length calculation and the gc arena=
=2E The size limit is unchanged=2E<br><br>Change-Id: Iecdf8c79b2a3aabf26476=
c7a36c4b132fcef9e45<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Ger=
rit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095<br>Message-Id: &lt=
;20261218182611=2E19388-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261218182611=2E19388-1-gert@greenie=2Emuc=
=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---=
<br>M src/openvpn/init=2Ec<br>1 file changed, 5 insertions(+), 18 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/95/2095/5</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/=
src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2Efdb26ab 100644</spa=
n><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/in=
it=2Ec</span><br><span>@@ -299,27 +299,14 @@</span><br><span> management_ca=
llback_send_cc_message(void *arg, const char *command, const char *paramete=
rs)</span><br><span> {</span><br><span>     struct context *c =3D (struct c=
ontext *)arg;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    size=
_t len =3D strlen(command) + 1;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    if (parameters)</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
len +=3D 1 + strlen(parameters);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (len &gt; PUSH_BUNDLE_SIZE)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    char cc_string[PUSH_BUNDLE_SIZE];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (!checked_snprintf(cc_string, sizeof(cc_string), &quot;%s%s=
%s&quot;, command,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                         parameters ? &quot;,&quot; : &quot;&quot;, paramet=
ers ? parameters : &quot;&quot;))</span><br><span>     {</span><br><span>  =
       return false;</span><br><span>     }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    struct buffer buf =3D alloc_buf_gc(len, &amp;gc);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    ASSERT(buf_printf(&amp;=
buf, &quot;%s&quot;, command));</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    if (parameters)</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
ASSERT(buf_printf(&amp;buf, &quot;,%s&quot;, parameters));</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    bool status =3D send_control_channel_string(c, BST=
R(&amp;buf), D_PUSH);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    gc_free(&amp;gc);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return status;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    return send_contro=
l_channel_string(c, cc_string, D_PUSH);</span><br><span> }</span><br><span>=
 </span><br><span> static unsigned int</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail">chang=
e 2095</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2095 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--QE5jB3r9h6U=--


--===============6836627506850148864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6836627506850148864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6836627506850148864==--

