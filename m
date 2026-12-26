Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3D1606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ITj9HSRc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l1Texjyb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Azp0XWPl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BSO2otCd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UZHPZWs32cN39VUJmstqmnzoUMWsackm6OiSNC+mLCQ=; b=ITj9HSRciMBnnYSn4XMJ6FnhEi
	61wcr4pOzQEHTI8pELpUw06Tozcb+Gnfnmod1M0Gs9ETiPW/P+bCucv/bp+hgyCcaiXfTXFSDm9Ww
	ZmMQCcsZi90q1m6lv4e+KYLOLtQf+LKp24qt+4giVRsFCAB3iUdfR26zlR982THTKcuI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSMR-000000000Uq-0tNk;
	Sat, 26 Dec 2026 14:03:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSMQ-000000000Uk-1GuD
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:03:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mM73h03Mlxr0wNPms+JE09+wCtRG/x6sJpuYSPFvKGw=; b=l1TexjybYsADqel9E5DDSQSXwO
 H99nu2WiFk7ByYu6yGZ0vUQlJA4lgJp5grXFt8vrWDfYIb9ls1OCmXsmC+d3ZWQaG2RB7l4AVoV0H
 iiJiPGoVPOw46+0gj64IC6gtbuNtdK/X1BxEPYcEUwgehIbdj6MP7k/Dzf9nNct8+3fA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mM73h03Mlxr0wNPms+JE09+wCtRG/x6sJpuYSPFvKGw=; b=Azp0XWPlK23iNqbiA/a79HLHZl
 wGXQiTFQqE4q1lF5UYpGRA6qLFY/g5KbroO/aA96fNUoDO9f2oIWLJs1nb3uxRgriRuclg0CKGaps
 zL7OV4EdiTiPXSm8IpOTMqG1mlcCOCFt07gqzY/b2BPz0OXb1yHns9anxiiZZ5aw+e1o=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSMO-000000000UV-2lOr for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:03:02 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so21319525e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293774; x=1798898574; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mM73h03Mlxr0wNPms+JE09+wCtRG/x6sJpuYSPFvKGw=;
 b=BSO2otCdVTrM6GQIqtB8gE0Qbpuf6F9LwBazSafyBfPYq9FHqdXjb20Ac24NIaB9Wd
 7I+ZS6iIKzRBXUgXGJbwMjZ17y95Jm8GOMOKv4MMDVzGEs8sB7lACBBv6JHDgA5sQnC+
 LaoRDKmc9xcxMWT/0E3sah7Ug1qhzSk5ElF6yLrKZ1qPo5qJfcUqTKE6RtJx/aoqLywm
 z4pIlYRTniiytZo/fpBr4ZoNlZH9AEFBts+YD6rNuxp0Kscm2a5VmAQISvp0k8lEgPtt
 20Wx3Khqk7PsEMRYNLqX8sMO2Hg31Kpqs6XzWxY3v8T6WRQNTEuImUpStk8Jri5dkwJx
 qgZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293774; x=1798898574;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mM73h03Mlxr0wNPms+JE09+wCtRG/x6sJpuYSPFvKGw=;
 b=crNsi/VerOX8f25fwG0lexHaNfkq0CT8yWDIwHAjBySrfJwfB34/nyWCEaL1OllQkS
 2IKjtF5Vi5Hm4qlSsWXewtrYwMJUKc8hu+5Oqvfpn0bSPXFPUoiKwRWCu7G45iSH0TQj
 MivQL3/1vJE4lyOdTfTj9IjdisSB8UU/7OGByGsKQxVRD3R5O0sWFMSRvNqiDWJ1Q/sb
 8Js/3C9pcjWKV5P46+N/zN/OfnbzjAXTDf7LN6WfHbcQsX8M2xuB+0cVNExdzx7yeT3e
 5tA1djIEYz+AHon9UUqE/3iEpE4ew9eKdqFp08pFrPk3HVqYZw7WlqwR6XL+Cqgs1xg/
 sxSQ==
X-Gm-Message-State: AB4q+uEUVq6s6M3rCeV6WjlPe/F8ThCgsfmV5WUHP5jV3jrZx+AEho98
 yuDjd/nULmdRHACw1+f4yQQRO/jDDpe3wvk8FRkKwHVXYm0cAPfdShXJvgAaXZLaqlACE1xd7O7
 9vUHlxFonuC/v1YObDslueHB18FEg06Kgy2tigM2yVw1uFTDbkccwsg4iaSaQQb78L6+X
X-Gm-Gg: AZFdTZfIbf3CXLNTr+Grwu9OEwklvEY1pjvO1wVTnSi+Zl0eL5voH/GO7nG05IZsuQA
 eZHnUQcGYf9VLv9MjvebFLgRqgkvenlzjr18D11GcBA+7oTDvFFqPj/1ueqFzqy6dnJwe/7KQX+
 YROlKuOiKQOFQcJtKk1mASynleCgwO5DdYpT4+I+hI0o+eHVpTP1R6qd4v/h1K1eN9M45M19KXo
 Lkt3f/Vb+XayydlFS1fzsVNRzmIAtbOO1aiXVBoMTW/nLddqF4bScNRN0MzicMEsS0FdR3rizoG
 a+QISSrgSPsiURumKK1xXiT0WVXtsxPrP+3p26zy6al9Xm0O64aL4x/M8m+uXHr3gP2o2dX1XJ/
 ++RZOCwCO1qWTNGiSntsp+VPySz0uq3e6wQ4AGabNSFIX1TNDUrT/3kUOmSyQODp/ELUnrgTooJ
 njkmi08r3X78nwCbwfsTAJaUhK96AzhjTFy3mQmcWLcPN+d3CsBDNHbUMxUseJKwqk+QocEYDty
 22i3BgHbLuz8/VVjywr3xKRCm65Q19sqpC/Rf1rxCLkqBruaqTXahDoZu16uJss6vXhrUFna12W
 Sn5StXtVa8fJEPeh88J66ASZ+NG/YHC8yRaUX6TvIBRIgy0QyT6Ls5+SMd4GoPg3pSK12FsT/Q7
 WRfzOBRygLqsqdSE+eBiLPOwRYWtsoMgvvmmPvQzuNE5baiudj8ZSbmiY6qB1V40FffJXFj7Wlk
 KKLWY/7qiSKmIQc0y6UJgWWy3QPm4AqjH2iD8P7w==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id
 5b1f17b1804b1-4bdcf8b913bmr229821915e9.26.1798293773877; 
 Sat, 26 Dec 2026 06:02:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc3a3fc58sm373009755e9.13.2026.12.26.06.02.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:02:53 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:02:52 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb75893d1836
X-Gerrit-Change-Number: 2495
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2495?usp=email>
X-Gerrit-Commit: 6cf45929c8e8e2746a613ae68f5d3affa7f47440
In-Reply-To: <gerrit.1798288735000.I675d231d91ee66db6292f660424fcb75893d1836@gerrit.openvpn.net>
References: <gerrit.1798288735000.I675d231d91ee66db6292f660424fcb75893d1836@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4NzM1MDAwLkk2NzVkMjMxZDkxZWU2NmRiNjI5MmY2NjA0MjRmY2I3NTg5M2QxODM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fb04c4fd3e1b488ab5f248f86ee010cfb07615f9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhSMO-000000000UV-2lOr
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: systemd: Protect
 the kernel log and the host name
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0241469995704622006=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0241469995704622006==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lKkv2P3nwfU="; charset=UTF-8

--lKkv2P3nwfU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2495?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: systemd: Protect the kernel log and the host name
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

systemd: Prot=
ect the kernel log and the host name

The unit files run OpenVPN as root wi=
thout CAP_SYS_ADMIN and
CAP_SYSLOG=2E Root can still change the host name b=
y writing to
/proc/sys/kernel/hostname, and read the kernel log if
kernel=
=2Edmesg_restrict is 0=2E OpenVPN needs neither, so set
ProtectHostname=3D =
(systemd 242) and ProtectKernelLogs=3D (systemd 244)=2E
Older versions igno=
re them with a warning=2E

This affects scripts and plugins: "dmesg" and "s=
ysctl -w
kernel=2Ehostname=3D" stop working, "hostnamectl set-hostname" sti=
ll works=2E
If the host is renamed, they see the old name until the unit is=

restarted=2E If a drop-in sets User=3D, systemd before 255 also enables
No=
NewPrivileges=3D, which breaks sudo in scripts=2E

ProtectClock=3D is not s=
et because it adds "DeviceAllow=3Dchar-rtc r",
which would give the service=
 access to /dev/rtc0=2E

Tested with both units in two virtual machines (sy=
stemd 255), with and
without data channel offload: the tunnel, scripts with=
 sudo, chroot,
"user nobody" and the auth-pam plugin work as before=2E

Ass=
isted-by: Claude Code:claude-opus-5-6
Change-Id: I675d231d91ee66db6292f6604=
24fcb75893d1836
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava <camilomendo=
za=2Edev@outlook=2Ecom>
---
M distro/systemd/openvpn-client@=2Eservice=2Ein=

M distro/systemd/openvpn-server@=2Eservice=2Ein
2 files changed, 4 inserti=
ons(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/95/2495/2

diff --git a/distro/systemd/openvpn-client@=2Es=
ervice=2Ein b/distro/systemd/openvpn-client@=2Eservice=2Ein
index 340603e=
=2E=2E0385111 100644
--- a/distro/systemd/openvpn-client@=2Eservice=2Ein
++=
+ b/distro/systemd/openvpn-client@=2Eservice=2Ein
@@ -17,6 +17,8 @@
 Device=
Allow=3D/dev/net/tun rw
 ProtectSystem=3Dtrue
 ProtectHome=3Dtrue
+ProtectK=
ernelLogs=3Dtrue
+ProtectHostname=3Dtrue
 KillMode=3Dprocess
 
 [Install]
d=
iff --git a/distro/systemd/openvpn-server@=2Eservice=2Ein b/distro/systemd/=
openvpn-server@=2Eservice=2Ein
index 3462f33=2E=2Edce2a01 100644
--- a/dist=
ro/systemd/openvpn-server@=2Eservice=2Ein
+++ b/distro/systemd/openvpn-serv=
er@=2Eservice=2Ein
@@ -17,6 +17,8 @@
 DeviceAllow=3D/dev/net/tun rw
 Protec=
tSystem=3Dtrue
 ProtectHome=3Dtrue
+ProtectKernelLogs=3Dtrue
+ProtectHostna=
me=3Dtrue
 KillMode=3Dprocess
 RestartSec=3D5s
 Restart=3Don-failure

-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I675d231d91ee66db6292=
f660424fcb75893d1836
Gerrit-Change-Number: 2495
Gerrit-PatchSet: 2
Gerrit-O=
wner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>

--lKkv2P3nwfU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va <strong>uploaded patch set #2</strong> to this change=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail">View Chang=
e</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">systemd: Protect the kernel log and the host name<br=
><br>The unit files run OpenVPN as root without CAP_SYS_ADMIN and<br>CAP_SY=
SLOG=2E Root can still change the host name by writing to<br>/proc/sys/kern=
el/hostname, and read the kernel log if<br>kernel=2Edmesg_restrict is 0=2E =
OpenVPN needs neither, so set<br>ProtectHostname=3D (systemd 242) and Prote=
ctKernelLogs=3D (systemd 244)=2E<br>Older versions ignore them with a warni=
ng=2E<br><br>This affects scripts and plugins: &quot;dmesg&quot; and &quot;=
sysctl -w<br>kernel=2Ehostname=3D&quot; stop working, &quot;hostnamectl set=
-hostname&quot; still works=2E<br>If the host is renamed, they see the old =
name until the unit is<br>restarted=2E If a drop-in sets User=3D, systemd b=
efore 255 also enables<br>NoNewPrivileges=3D, which breaks sudo in scripts=
=2E<br><br>ProtectClock=3D is not set because it adds &quot;DeviceAllow=3Dc=
har-rtc r&quot;,<br>which would give the service access to /dev/rtc0=2E<br>=
<br>Tested with both units in two virtual machines (systemd 255), with and<=
br>without data channel offload: the tunnel, scripts with sudo, chroot,<br>=
&quot;user nobody&quot; and the auth-pam plugin work as before=2E<br><br>As=
sisted-by: Claude Code:claude-opus-5-6<br>Change-Id: I675d231d91ee66db6292f=
660424fcb75893d1836<br>Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;c=
amilomendoza=2Edev@outlook=2Ecom&gt;<br>---<br>M distro/systemd/openvpn-cli=
ent@=2Eservice=2Ein<br>M distro/systemd/openvpn-server@=2Eservice=2Ein<br>2=
 files changed, 4 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/95/2495/2<=
/pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/distro/systemd/openvpn-client@=2Eservice=2Ein b/distro=
/systemd/openvpn-client@=2Eservice=2Ein</span><br><span>index 340603e=2E=2E=
0385111 100644</span><br><span>--- a/distro/systemd/openvpn-client@=2Eservi=
ce=2Ein</span><br><span>+++ b/distro/systemd/openvpn-client@=2Eservice=2Ein=
</span><br><span>@@ -17,6 +17,8 @@</span><br><span> DeviceAllow=3D/dev/net/=
tun rw</span><br><span> ProtectSystem=3Dtrue</span><br><span> ProtectHome=
=3Dtrue</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ProtectKerne=
lLogs=3Dtrue</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Protect=
Hostname=3Dtrue</span><br><span> KillMode=3Dprocess</span><br><span> </span=
><br><span> [Install]</span><br><span>diff --git a/distro/systemd/openvpn-s=
erver@=2Eservice=2Ein b/distro/systemd/openvpn-server@=2Eservice=2Ein</span=
><br><span>index 3462f33=2E=2Edce2a01 100644</span><br><span>--- a/distro/s=
ystemd/openvpn-server@=2Eservice=2Ein</span><br><span>+++ b/distro/systemd/=
openvpn-server@=2Eservice=2Ein</span><br><span>@@ -17,6 +17,8 @@</span><br>=
<span> DeviceAllow=3D/dev/net/tun rw</span><br><span> ProtectSystem=3Dtrue<=
/span><br><span> ProtectHome=3Dtrue</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ProtectKernelLogs=3Dtrue</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ProtectHostname=3Dtrue</span><br><span> KillMode=3Dpro=
cess</span><br><span> RestartSec=3D5s</span><br><span> Restart=3Don-failure=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2495?usp=3Demail">change 2495</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb=
75893d1836 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2495 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomend=
oza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--lKkv2P3nwfU=--


--===============0241469995704622006==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0241469995704622006==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0241469995704622006==--

