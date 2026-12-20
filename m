Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F72606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SYF4mCkl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bpZlFjGH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JudByys9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e+i+sSg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=huJQ5ymb/sCkOccwFaXIPrJNE9N2JBEfLlX9ynvLnd4=; b=SYF4mCkl7RwqUme3Omfw1CSE2p
	pOWj1e31bOPdkDh+Op86yuKiXfwIEoevHkpBULe2DRI3fS+NIEo8av+yNfvUH8VsnvMB8cZiFahFU
	vsG3KGXbqKzcWx0dZQSlJ0RYaYrKmhcPMqdKVppkh6LMlx4LK4RVdfLpCGQUC3oXeaQA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGxQ-000000007sm-0jjD;
	Sun, 20 Dec 2026 13:28:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGxN-000000007sc-3qBv
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:28:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SSoeuk+vBDnx0D5XkXvNEopHqu06HCOfiwIqSK2M43g=; b=bpZlFjGH2ByNru7vUOgabhCUn5
 D1j7VdGEWLw1yYYA7xLpDl+cLZK29P4xLqqxHnLRajneiaJ1OORvtwWa3ftdv2p26IO6eezMvbpAD
 5iVgQFM1pqBV+lqrIIb4ccFv2cd8JR9TapEFEsFbUK/L4ngeqjjSKAKaWzV9Vpn0qhn0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SSoeuk+vBDnx0D5XkXvNEopHqu06HCOfiwIqSK2M43g=; b=JudByys9rMcK2Ldlir4iBc1kVH
 CD3nqadA73sHYLk6Y44fV3Y41kNc2y1Z0TWtU+McHWDp+lEdOaXiPRz6lbFuGfyihxxByyFoK7ZF/
 GTYZqQ4c8Qii5QBCRX5UFqqp0oX0WVpn2UEpsAX9quqHzmVUlirgqEeiLBXPzmgauTlk=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGxN-000000001vD-1BA7 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:28:09 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so20288235e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 05:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797773283; x=1798378083; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SSoeuk+vBDnx0D5XkXvNEopHqu06HCOfiwIqSK2M43g=;
 b=e+i+sSg5Zbhf+6Z481xE0iOe48Cf4o+y9abUBi9cqiA3GrLWE6LadvHMjTY7VZGXoG
 5irXKx6OAStX8veVh8CZflJFva9cXtQXuTUFL+fGlF3GbHAV6QoFLXpadUkFBFOUhils
 M5cbjuAmLW5SxWq0EaFn4ewhW5GpGny0K+2weNCNrDcLH3HHAdX/InZmePqJnDEB+Pt/
 OIPmhfdu+CGb81K3HnZaafoXJFdssP/EfdXyvCCb560K/7XtY9BTgbIhWTeDpL1dSrwC
 2egUtQF0d6q3JL6Q9cqHTZb7FejVcidXotLhjQbMLf3FvOWOcjller/WLJRFPyVuzT5W
 ydLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773283; x=1798378083;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SSoeuk+vBDnx0D5XkXvNEopHqu06HCOfiwIqSK2M43g=;
 b=i5bdUGD+l54FYjrM/6gv55AxrXqV2/TFVqG9OaLImbOIA4sbME4cirPqeubdcvr5t/
 CAGjTbqYGuOS7H4J2FXGOu/vq0RQZWsyid69m9gi5uSxoIaRK8UPFdiMC8GfCa2pe3tp
 BbOjx4iQN6fmkc+zNeDWbxSwKExdsdLCgE2jzQFS2psC8N1PlEDXYhhJaeahy4BdpULb
 WeYZDDHoQvB5lsjLggqciw/gk1NzaiaIvDFdhkLRHtSPU2LyG0GzT3uEWQYmEZPT0MmA
 waTSdCzsJ4gq/H/iHgiZBdB43Mat4UHXPLoqooMvTvYhP1kOqr0Sxt++Ia/xp39NG1ij
 IrTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGTuIFxJX2Eent9wU7dKYVeJNHKPD7eMu1FUBwLSht8ak0ZYfqgxT47MPG+whNZmh9KamchNyBqdRF5HP3Z@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHVOLZ8KNzRI348c6qbv+fmFqic2UKi0bIQT0qJ0G0vaoUt+ENr
 85/nKznAv1lQdHc5XPAca8c+N0jbNfHBb/Lt2faD3hXnCYN2cGN4T94RAjEOaXfb40UBiASjrLv
 nfb7NCs6R0a/8sKoRcbHa1OQGGhE+b2zNxJ8hWxOZUuiSwoQvfkWQsnjvKTom8E3uvzWkiWaehG
 Qgs2Frtg==
X-Gm-Gg: AZFdTZeLMhcGnyE3hvMcFR+OYLsiizfDbudE7uxnR3mQ1U9kSl0BAH1fA7RVKmAJyMv
 EuvTFY2CulBq5bD/6fWYbsAYHdWc7cdYRjbwG/aEdK8qYkHn28isvv4lD7FR3jLycBlSw785ppZ
 b8GyukIUlXMM3qoyirB5Bkj8r3M+iGvy+GqPFW63fULDOFbS4u3VtyEG7yU0wZrBoTiap6BHc/G
 uV/zLSRld2AZ9NKRv3P4smJ4bk/h8BrO8tGtuR0uFTndbPJxRfgW/Pkyth4ZN2yrIG1TUpmRKy9
 boIR97hagv7z+2ntBSCZyxM/whox3ZB+X/dBrdnBOShXT+V9hTaWnWjl53TgdVPgFSVagtRlnYM
 cF6OTiHWa75mVeiCMa+H/yoISuyFwjVKeR1NjR6gXOx9yv3N9OR/rwh7t9ePDCi+CIWl1R5AYke
 tDZvOJOqizXxDqhCS+K+AnxCWirCmX8yAFqanFVsnoaC+oRYTP7zDXpOW4NXaNcx2ijb5cSq2Tk
 gTuDOx6pwY+JQgaPGzqhgz2KwuYJNJUPiAbFMvZN0PtUBfsbDqq0gGtqKa4LC02fgEaj7tTJ3/2
 LMrO/aP3IOiywCWxytLk/KvOQu0x0oPeuUhRJDfveepSUxzw/2mCah5jHVmAYJjpP42BHCXkpve
 Ku4wXDbzih7uiQp6zaDteVfrVlq4wwnrLKnNFkWUk2ILLZ15bixiYfEGy3wUmRHBAmVj1koBAET
 rVoyCyiKYaTaag9m0ADfbZip5yd0yMHPom7OZogQ==
X-Received: by 2002:a05:600c:4691:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdbcf193cbmr28002745e9.29.1797773282566; 
 Sun, 20 Dec 2026 05:28:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm10245389f8f.17.2026.12.20.05.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:28:02 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 13:28:02 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
X-Gerrit-Change-Number: 2095
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2095?usp=email>
X-Gerrit-Commit: 01d752b867caa8b2fe9537d7fdeb04f9162c3984
In-Reply-To: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
References: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNjQxNzcyMDAwLkllY2RmOGM3OWIyYTNhYWJmMjY0NzZjN2EzNmM0YjEzMmZjZWY5ZTQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <20c350f191a8003706f935d080c76803285d8f80-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGxN-000000001vD-1BA7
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5067684144370540313=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5067684144370540313==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vPwfA5shvFs="; charset=UTF-8

--vPwfA5shvFs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2095?usp=3Demail )

Change subject: init: simplify management_c=
allback_send_cc_message()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

init: simplify management_callback_send_cc_message()

Format =
into a PUSH_BUNDLE_SIZE stack buffer with a single
checked_snprintf(), whic=
h fails on truncation, and drop the separate
length calculation and the gc =
arena=2E The size limit is unchanged=2E

Change-Id: Iecdf8c79b2a3aabf26476c=
7a36c4b132fcef9e45
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
A=
cked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2095
Message-Id: <20261218182611=2E19388-1-ger=
t@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612=
18182611=2E19388-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
---
M src/openvpn/init=2Ec
1 file changed, 5 insertio=
ns(+), 18 deletions(-)




diff --git a/src/openvpn/init=2Ec b/src/openvpn/=
init=2Ec
index 49fcaf6=2E=2Efdb26ab 100644
--- a/src/openvpn/init=2Ec
+++ b=
/src/openvpn/init=2Ec
@@ -299,27 +299,14 @@
 management_callback_send_cc_me=
ssage(void *arg, const char *command, const char *parameters)
 {
     struc=
t context *c =3D (struct context *)arg;
-    size_t len =3D strlen(command)=
 + 1;
-    if (parameters)
-    {
-        len +=3D 1 + strlen(parameters);=

-    }
-    if (len > PUSH_BUNDLE_SIZE)
+    char cc_string[PUSH_BUNDLE_SI=
ZE];
+
+    if (!checked_snprintf(cc_string, sizeof(cc_string), "%s%s%s", c=
ommand,
+                          parameters ? "," : "", parameters ? para=
meters : ""))
     {
         return false;
     }
-
-    struct gc_arena g=
c =3D gc_new();
-    struct buffer buf =3D alloc_buf_gc(len, &gc);
-    ASS=
ERT(buf_printf(&buf, "%s", command));
-    if (parameters)
-    {
-        =
ASSERT(buf_printf(&buf, ",%s", parameters));
-    }
-    bool status =3D se=
nd_control_channel_string(c, BSTR(&buf), D_PUSH);
-
-    gc_free(&gc);
-   =
 return status;
+    return send_control_channel_string(c, cc_string, D_PUS=
H);
 }
 
 static unsigned int

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2095?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
Gerrit-Change-Number: =
2095
Gerrit-PatchSet: 5
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>

--vPwfA5shvFs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2095?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">init: simplify management_callback=
_send_cc_message()<br><br>Format into a PUSH_BUNDLE_SIZE stack buffer with =
a single<br>checked_snprintf(), which fails on truncation, and drop the sep=
arate<br>length calculation and the gc arena=2E The size limit is unchanged=
=2E<br><br>Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45<br>Signed-o=
ff-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2095<br>Message-Id: &lt;20261218182611=2E19388-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1218182611=2E19388-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/init=2Ec<br>1 file=
 changed, 5 insertions(+), 18 deletions(-)<br><br></pre>
<pre style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/sr=
c/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=
=2Efdb26ab 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><spa=
n>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -299,27 +299,14 @@</span><b=
r><span> management_callback_send_cc_message(void *arg, const char *command=
, const char *parameters)</span><br><span> {</span><br><span>     struct co=
ntext *c =3D (struct context *)arg;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    size_t len =3D strlen(command) + 1;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (parameters)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        len +=3D 1 + strlen(parameters);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    if (len &gt; PUSH_BUNDLE_SIZE)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char cc_string[PUSH_BUNDLE_SIZE];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!checked_snprintf(cc_string, size=
of(cc_string), &quot;%s%s%s&quot;, command,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                          parameters ? &quot;,&quot=
; : &quot;&quot;, parameters ? parameters : &quot;&quot;))</span><br><span>=
     {</span><br><span>         return false;</span><br><span>     }</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    struct gc_arena gc =3D gc_new();</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    struct buffer buf =3D alloc_bu=
f_gc(len, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  ASSERT(buf_printf(&amp;buf, &quot;%s&quot;, command));</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    if (parameters)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        ASSERT(buf_printf(&amp;buf, &quot;,%s&quot;, param=
eters));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    bool status =3D send_cont=
rol_channel_string(c, BSTR(&amp;buf), D_PUSH);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    return status;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    return send_control_channel_string(c, cc_string, D_PUSH);</span><br>=
<span> }</span><br><span> </span><br><span> static unsigned int</span><br><=
/pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2095?usp=3Demail">change 2095</a>=2E To unsubscribe, or for help writing =
mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2095?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2095 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> =
Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>

</body></html>
--vPwfA5shvFs=--


--===============5067684144370540313==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5067684144370540313==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5067684144370540313==--

