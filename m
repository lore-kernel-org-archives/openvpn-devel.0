Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E4B606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Jv4Um6Ia;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JqgfmQRS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BVQ1VWsY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KUF69szU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UQ++jLodEer8ntavlpa5pTFtzdqldtlNggI0Hn6Uz9Y=; b=Jv4Um6IaZGDNftwEbIDs6JDl1j
	x+zAqifrxhLMhB+DHlN7JXa5UIRrGqpai3WrKT7LQ8WY+jYDIX2Eeneh7RLB1VPTdstuqUIs9yz2w
	fkqbB8c+7eTlpQLsvuRQxFvnl8oRJzF6LF0gMGMPl0OJ5aVeSauPgisXctgI+gD4tYSo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf1nY-000000005FR-0B5W;
	Sat, 19 Dec 2026 21:17:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf1nW-000000005FK-0jOM
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:16:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w0NW8ZfOjk+DBkh0z5M4vg+BTt/vJhLxy1L00C4hRkM=; b=JqgfmQRSgQGT+BbBhTudtfp7X8
 4o7mwNGcQ2ziaJttUzcNSLi5JiVK/hRsbulRQVMGaVAws9JGbN02bJp54mMytsn2Qg7NjW1v+MXu4
 hZShFxFDUwMj6TB4rbSqp4M4h4sJJ+5+ktLer9vjEV51BW75yKx0YfvW4xxpPVdaP0i4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w0NW8ZfOjk+DBkh0z5M4vg+BTt/vJhLxy1L00C4hRkM=; b=BVQ1VWsYz5uSoQOidObsm9phFg
 H6diUgTVBAjogejokkUI5iH4/v7JmNqNIF0Pp4GFiMOS4NAF279ZCGyAjoF4AII+jRDjGaYryqkSC
 7RYCavtSvAnCJJkRwyNgQ9VdDu1hqjS5NWp+3olf77mIc8KBXvOidj3/8JHMmM1m09CQ=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf1nV-000000007Xm-1xtA for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:16:58 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1897578f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 13:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797715011; x=1798319811; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=w0NW8ZfOjk+DBkh0z5M4vg+BTt/vJhLxy1L00C4hRkM=;
 b=KUF69szUHvg4B6MRWERUU5AjbOsYsr17aoYeOgqTEe0vwnrkvS3CiCTDYjtq7BGWNY
 4r+/0ad0QS6OywwWR2nks7fZSiO4AEJOkBMPIt+YaheW5rrcDNqq7h4meTNadglyS0fh
 knOKFioZ8MrnstoDCYd7t8lSnE6K+GZLXAO6MArGo5E+TyKNYbpLoAw1pLugiPHaN9C3
 zaos7NP+hHQNP4RZe1DIJVFVuzfoQzyyL0lz2cMO/4oXvVfeuCHGggY1WMb1prJCtfQ8
 +43mXCq2ti8hBgFwWO2YbTUm+/4xsRNB66Axuk1ltKPhDZOMmKfqqy6HMy8bqmYGMeCw
 Ot6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797715011; x=1798319811;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=w0NW8ZfOjk+DBkh0z5M4vg+BTt/vJhLxy1L00C4hRkM=;
 b=T4WZvTqNS5UvPPrzMjEJ4RBs2dSP81X7kjbZ9Ssi4lp4ghRSCKrN7eop1XYdcjMvir
 XNu/alEgkMIK+BNifHos6JDFxqWXWN1eXG9nsaUVdw6xQHgg5Zq51bgOxl5mmDw3kYkg
 bNO5XmRuXMqniWZvQMkmQzY00Zqy2Ck2hGsC6qQT2M5cy1+PEp88sX6sV65Ltra6+zhS
 pcXRMrqQ5cXRMzLi2SvLxQ6ym7o9yZWMn0PbdMZNZQATeMRhhwVSsiv1xEXyw5l2sm4E
 N7X7OgsVT8KcY3Xb9Oe4P9NgogY/Qh0pbEy4yWtMAe5LMW5H0IG1uSXD4G7YJ/8xUWJO
 IbFg==
X-Gm-Message-State: AB4q+uHKJThocJJWbzHvSjPRAITir53Lb3kSsemg6D6mhOGKEdjNG6zw
 1RKwXxkefF4x145qyRUncZkgqA9Zcs3+NkuSlAY67jE9cUYmzagaJnZo/LZQga1Mvh07mgL5vdK
 ykBorfKaFXPClEAHn9y1cFxijMEb/VVGtv9mth1GEE2ZfMUwjMwOAmuREFCxi/Mevi/Kz
X-Gm-Gg: AZFdTZfnYqQk3orkTCX1TUD4JViUoM87OQV4SyerPiIITQOXWEWa9fxpBb/uJ3FxA3W
 Bw0NQ2MuKbihJNsBh63HLT49tG1iXmbkPb3JcPROKqEHHG5yjn369C2e4cs9TM26kxw0YCXS+Zs
 drRJWQ7sq0EIg9K1ITRD5KmUhQzU1OQ0k+rQPXeA6YvkVfn1lCoCuu6ewrLi1N+FlqAo3ONziFb
 y1sPf8ZRYK3PBP7lkt+L/YEycMCKPnjYYmXec8YaG9LdCic5e7YK0E0B2y0AWHuTHaCEgzRnsdj
 vpTAK8lyd3/865EUtGbSJCSbyhrDeX4vrTgUR3vuS/3y3jlunir4jwoIwaLrxXTYM0L5DNuXR84
 +cF3IKcTUipOdnvnoFndrceTvsrSDkZ1DdLLIrPAIDxyaXIkJEp3yQjDBBPf5LCvmQrpuoMz0LS
 onp0XjGfDaEw1Xktn/SsJzpyZR1R/VUuwOpSBiTu27LDmd6H6kJ+2xLEuZRow6t9MVMSL/noZVg
 KT/xIMTC9xjHeVbehOusgxLyuiu8Rz3uXzv70Rh8wVcGhzo2bKl/LpcFH2EVhkRibwJq8L2FV/f
 eueBwghi5gdZpScLG8XxWde7K++5Fjq4yUJ7T8nXO0A7ZJwbKHYMDwGovPnFLguLqhFBG7160wp
 LZ1n0Y6dWKF8VR2dd4oRtTQBx2gxqNPVmAA8xc/yfI1OuAAWV/CtKWSvQcJp6OlHpOP3/XD4l5c
 rdIW9gcmUEBv3iqYb4KB/MdvhDby+WtY5C2v66Dg==
X-Received: by 2002:a5d:5d12:0:b0:4ef:4e21:5dc with SMTP id
 ffacd0b85a97d-4ef4e210918mr3249941f8f.3.1797715010726; 
 Sat, 19 Dec 2026 13:16:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeeeffdcfcsm6231820f8f.52.2026.12.19.13.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:16:50 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 21:16:49 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: 4b8263ea800db7d09953aadc2b84792d2d1d7593
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c340425d93d901e1c3357fff3e687e993161313-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf1nV-000000007Xm-1xtA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: warn if
 --hand-window is not larger than --tls-timeout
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
Content-Type: multipart/mixed; boundary="===============3515925852220072108=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3515925852220072108==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lrSk2ADGfYo="; charset=UTF-8

--lrSk2ADGfYo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2433?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Arne Schwabe


Change subject: options: warn if --hand-w=
indow is not larger than --tls-timeout
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

options: warn if --hand-window is not larger than=
 --tls-timeout

With --hand-window not larger than --tls-timeout, the hands=
hake
expires before the first control packet is retransmitted, so a
single =
lost packet fails it=2E

Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35=
a5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2433
Message-Id: <20261219125729=2E6273-1-gert@greenie=2Emuc=
=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg42805=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M doc/man-sections/tls-options=2Erst
M src/openvpn/options=2Ec
2=
 files changed, 10 insertions(+), 1 deletion(-)


  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/33/2433/3

diff --git a/doc/man=
-sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst
index de4d=
324=2E=2E3aa710c 100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/=
man-sections/tls-options=2Erst
@@ -211,7 +211,8 @@
   seconds)=2E If the ha=
ndshake fails we will attempt to reset our connection
   with our peer and =
try again=2E Even in the event of handshake failure we
   will still use ou=
r expiring key for up to ``--tran-window`` seconds to
-  maintain continuit=
y of transmission of tunnel data=2E
+  maintain continuity of transmission =
of tunnel data=2E Should be larger than
+  ``--tls-timeout``=2E
 
   The ``=
--hand-window`` parameter also controls the amount of time that
   the Open=
VPN client repeats the pull request until it times out=2E
diff --git a/src/=
openvpn/options=2Ec b/src/openvpn/options=2Ec
index 8d0169d=2E=2E68d8062 10=
0644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -2551,6=
 +2551,14 @@
 
     dns_options_verify(M_FATAL, &o->dns_options);
 
+    if=
 (o->handshake_window <=3D o->tls_timeout)
+    {
+        msg(M_WARN,
+   =
         "WARNING: --hand-window (%d) is not larger than --tls-timeout (%d)=
, "
+            "a single lost control packet will cause the handshake to =
fail",
+            o->handshake_window, o->tls_timeout);
+    }
+
     if =
(dco_enabled(o))
     {
         if (o->enable_c2c)

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab3=
5a5
Gerrit-Change-Number: 2433
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>

--lrSk2ADGfYo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2433?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Arne Schwabe</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">opt=
ions: warn if --hand-window is not larger than --tls-timeout<br><br>With --=
hand-window not larger than --tls-timeout, the handshake<br>expires before =
the first control packet is retransmitted, so a<br>single lost packet fails=
 it=2E<br><br>Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5<br>Signe=
d-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2433<br>Message-Id: &lt;20261219125729=2E6273-1-ge=
rt@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-=
devel@lists=2Esourceforge=2Enet/msg42805=2Ehtml<br>Signed-off-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M doc/man-sections/tls-option=
s=2Erst<br>M src/openvpn/options=2Ec<br>2 files changed, 10 insertions(+), =
1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/33/2433/3</pre><pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/man-secti=
ons/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span><br><span>=
index de4d324=2E=2E3aa710c 100644</span><br><span>--- a/doc/man-sections/tl=
s-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2Erst</s=
pan><br><span>@@ -211,7 +211,8 @@</span><br><span>   seconds)=2E If the han=
dshake fails we will attempt to reset our connection</span><br><span>   wit=
h our peer and try again=2E Even in the event of handshake failure we</span=
><br><span>   will still use our expiring key for up to ``--tran-window`` s=
econds to</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  maintain c=
ontinuity of transmission of tunnel data=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  maintain continuity of transmission of tunnel dat=
a=2E Should be larger than</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+  ``--tls-timeout``=2E</span><br><span> </span><br><span>   The ``--=
hand-window`` parameter also controls the amount of time that</span><br><sp=
an>   the OpenVPN client repeats the pull request until it times out=2E</sp=
an><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec=
</span><br><span>index 8d0169d=2E=2E68d8062 100644</span><br><span>--- a/sr=
c/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><=
br><span>@@ -2551,6 +2551,14 @@</span><br><span> </span><br><span>     dns_=
options_verify(M_FATAL, &amp;o-&gt;dns_options);</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;handshake_wind=
ow &lt;=3D o-&gt;tls_timeout)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    msg(M_WARN,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        &quot;WARNING: --hand-window (%d) is not larger than --tls-timeout =
(%d), &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     &quot;a single lost control packet will cause the handshake to fail&qu=
ot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            o-&=
gt;handshake_window, o-&gt;tls_timeout);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span>     if (dco_enabled(o))</span><br><span>     {</sp=
an><br><span>         if (o-&gt;enable_c2c)</span><br></pre><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">=
change 2433</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/243=
3?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2433 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--lrSk2ADGfYo=--


--===============3515925852220072108==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3515925852220072108==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3515925852220072108==--

