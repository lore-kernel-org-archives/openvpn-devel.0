Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0AA606A322
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aXOnFazu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Sh3o9M/1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e9KDMd1D;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PAbmtlYq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=RDZp7qfUy413Rd7X//ibUmSY2cRDGMZNiqxVru90oB4=; b=aXOnFazuGVwExcTFEjGOtfpk2d
	kFnosWtTAEEuzHgU7ErB4s6Hpy4fu7lc3k8McNoQ0I+EM2svushUfyhlJWSdIMLzVrw/zR8rvJFW4
	skj67s01eg+UtjPBFXfvI5TwKKU2yQBSqWiQ8OtTWQf5Qkn2gosLYikwUlU/yCA1o11I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhR3O-000000006y9-34Os;
	Sat, 26 Dec 2026 12:39:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhR3C-000000006xw-2lqH
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:39:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eaMYASwQsKpa9vhi/J6TsBd0PovtLo9HW/MlLrcmitk=; b=Sh3o9M/1vu/E9oStVrAev+GVmT
 ZLIeesfiKmMMGB4p9JsgmAIF8xobXuK0kV6i6l8BHCk/7ahM05IhMmR/9e/pI8iEbVNUVaYglQcdb
 0RUgwCWc6fUEp3Z37QaXVGtwO1scwv37eoS2cJU2JuZimPNw7/77d73YOJMRQdYYoYSQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eaMYASwQsKpa9vhi/J6TsBd0PovtLo9HW/MlLrcmitk=; b=e9KDMd1DDmQ9BVEzaOM0WNiBQP
 Gq5bFDg/Z1y6qYIbicJGHTJO9aoCQdfOvOuxP4YO8hceHzPQOctIkL/IcZBQIzdaO46+7VeyZ9kho
 qtgnjKg6YlnQm4bImTZPVDhWza4xaPW4DjLjcH1zMtMg6/EgSUqUBqRjbecdcevx+eBk=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhR3A-0000000042e-1p7z for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:39:05 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso34783555e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288738; x=1798893538; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eaMYASwQsKpa9vhi/J6TsBd0PovtLo9HW/MlLrcmitk=;
 b=PAbmtlYqMzh+NljHj7LMVdRNcIggkQ7ncP6cMD0AjMq2SEqe9oLAatOXHps2zZ2u4N
 5PkD22EqW4nRniVrxnlUZCL7N//eImss1bhkqMN11O3Ezv2oXLatZCErNeMkgQj6oPMz
 3y87n8UVxkc3eAz3N1x1AHUiiu/AfoXG3E1YO+bS+G8TzIkmywX4NBvJmTI/SjsJeKrb
 N6iafUHW7iZk0C8G2eppdaq0ftev//QAFi7birEVPRRrG3GjGjuHaoumtP2SLULBz+9b
 SU4E0WcakENF1PBr4HmhFz9nU+/+oSlvOClLZn8O6jkkh4W4vHEFaTlLF7R/0Ty9VBjJ
 Xu6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288738; x=1798893538;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eaMYASwQsKpa9vhi/J6TsBd0PovtLo9HW/MlLrcmitk=;
 b=JBZS/mJsTW6e08Bjq+0ezVHdbGdw9t5oOTKw3PgC7N207fKUXWIi3qQb1BCaKfy8KN
 7lQkwI02Eob82TrrEang1mz9kZnE1+ZNxf3xHl4uGBZBG4/4pbEncGO4moMQlDfgCrRs
 I59X4+0UH/RHsZEusDVDlk/KjaHN98frBNuMVOrzaQxdBdQz3J4d+QbLoRm7gKIBQSTl
 q+iavYyz/9Uf0befnP4CWLpUpWoAmqe7h5Wl5LdErc1/ocN0ZwLFyKmRAGXS1B1hhDQU
 IfAGO9A42gXm+Iduj85vJqTHHeDWT7/SH8QJNysJj2xEGnrkVbGZ9AqZkVQ3TY9X4qdi
 C09g==
X-Gm-Message-State: AB4q+uH4ndQeesG3qw4qe0CL57C0Nxn8MmoiUxpzos1sWJBmyWdvJaHN
 5CxHHa6xaii7eJ13nu4MIrXY8DnEDk6YXB0VYjKtL1MQpqZ4UA0RFClO3J8AI0x6yrs2My1RNbP
 oNDycAK3ry/JGwBTw5s31CFv/FmiI730eOLvjz2b1baqRfaljdoFT9510lBEaIUD6M9vc+zgFAF
 TajT23Iw==
X-Gm-Gg: AZFdTZc1SEzcZewIvDwL92Db3vnKUUtIjp6Wle5wiacO3dLV8keN028U5Hca3H8UDsl
 /lKyce2ouuRo7ZCTzIuz8UkIrd9mQcV3O2AZtsXMbRKFgQAuvxHfakDr8r2fvyUUvrMH2hDXu19
 Hh0QxvbzaSb2uy9+H7yWwB+mzQDngYhClZsjat0Svny8ts0He/Qmv0xq31+8J5EhvSPcf1dCyJA
 A/bWpQwFMIs8pUxh/H4RHpSvDomOPBEEkxeMf1faIVFgGjr42vd63m6HODkN41rGl3rs+XvFZUp
 wx/pRK3w0692BF1zgsH/zie+A/g56rb7x0Lca+xEeU5zl5/AO866K9FPP8W5PiI60HIn7+F5ZHf
 sl6kx9W4kRUxNRkj+y6M2tCOhYiDh+XIK6EpuDySUUicB6cgFl9bN6s/z9YXqyOLPQw8tEfOYp2
 3WiPocpaucNmRfCQLhJKl7GIsIgL3AmsaKs4jBaAPkKNHX8cMaIrNx85JEsTDbj6d4lS8NNUuz7
 ZlLNJgc8NBwhyKgQnLsKELxLUtQWgjF+nTWCrsz0+RYIVRwaGFmloNLcK54aHqI5vv67MolqrAb
 gxqjFhteH3UMd92+PdJT7tUEZzk33Su/yePAINNYAiyVe9kP/8JGJFC+gDTyb6M/2JA/Cl1H+gY
 ayVsEZyZRplW29w6Ipqb375dXu/oLYj0vxz30zO6wSkpBnRBE1U/bv8m/kDPUb3BY6w2jsph8d9
 KyNy9ToDfSuvVWFpvZKW23Wb2oahHGywkwxLHVsnt/6FaHs/UWsSnGp2OTfOY=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bdcf8ab589mr226208715e9.11.1798288737676; 
 Sat, 26 Dec 2026 04:38:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm666855165e9.2.2026.12.26.04.38.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:38:57 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:38:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb75893d1836
X-Gerrit-Change-Number: 2495
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2495?usp=email>
X-Gerrit-Commit: 217a5eed35402692f818a03db8c0cbe1417dc4c5
References: <gerrit.1798288735000.I675d231d91ee66db6292f660424fcb75893d1836@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4NzM1MDAwLkk2NzVkMjMxZDkxZWU2NmRiNjI5MmY2NjA0MjRmY2I3NTg5M2QxODM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <182e7e7d3fd2a341d53938c721017c8121f5dfaf-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhR3A-0000000042e-1p7z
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
Content-Type: multipart/mixed; boundary="===============4836367925322460257=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4836367925322460257==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Edv3oCi2inc="; charset=UTF-8

--Edv3oCi2inc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2495?usp=3Demail

to review the following change=2E
=


Change subject: systemd: Protect the kernel log and the host name
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

systemd: Protect th=
e kernel log and the host name

The unit files run OpenVPN as root with a s=
hort list of capabilities=2E
Without CAP_SYS_ADMIN the sethostname() call i=
s already refused, but
the same setting can still be changed by writing to
=
/proc/sys/kernel/hostname and /proc/sys/kernel/domainname, because these
fi=
les belong to root=2E When kernel=2Edmesg_restrict is 0 the service can
als=
o read the kernel log=2E

Set ProtectHostname=3D and ProtectKernelLogs=3D i=
n both unit files=2E OpenVPN
itself uses neither of the two=2E ProtectHostn=
ame=3D needs systemd 242 and
ProtectKernelLogs=3D 244, older versions ignor=
e them=2E

What changes for scripts and plugins: "dmesg" no longer works, a=
lso with
kernel=2Edmesg_restrict=3D0=2E "sysctl -w kernel=2Ehostname=3D" no=
 longer changes
the name, "hostnamectl set-hostname" still does=2E The serv=
ice has its own
copy of the host name: if the host is renamed while a tunne=
l is running,
scripts and plugins of that tunnel see the old name until the=
 unit is
restarted=2E

If a drop-in sets User=3D, systemd before 255 turns =
on NoNewPrivileges=3D
together with these options, and sudo in a script sto=
ps working=2E The
unit files do not set User=3D=2E

Two related options are=
 left out on purpose:

 - ProtectKernelModules=3D hides /usr/lib/modules, a=
nd then "modprobe tun"
   in a script fails even if the driver is built in =
or already loaded=2E
   Loading a module is already refused, CAP_SYS_MODULE=
 is missing=2E
 - ProtectClock=3D adds "DeviceAllow=3Dchar-rtc r"=2E Becaus=
e the unit files
   have a device list, that would give the service access =
to /dev/rtc0,
   which it does not have today=2E Setting the clock is alrea=
dy refused,
   CAP_SYS_TIME is missing=2E

Tested with both units in two vi=
rtual machines (systemd 255), with and
without data channel offload: the tu=
nnel, scripts with sudo, chroot,
"user nobody" and the auth-pam plugin work=
 as before=2E User=3D was tested
with systemd 249, 255 and 259=2E

Assisted=
-by: Claude Code:claude-opus-5-6
Change-Id: I675d231d91ee66db6292f660424fcb=
75893d1836
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2E=
dev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <noreply@anthropic=2Ec=
om>
Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRV=
sr
---
M distro/systemd/openvpn-client@=2Eservice=2Ein
M distro/systemd/ope=
nvpn-server@=2Eservice=2Ein
2 files changed, 4 insertions(+), 0 deletions(-=
)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/95/=
2495/1

diff --git a/distro/systemd/openvpn-client@=2Eservice=2Ein b/distro=
/systemd/openvpn-client@=2Eservice=2Ein
index 340603e=2E=2E0385111 100644
-=
-- a/distro/systemd/openvpn-client@=2Eservice=2Ein
+++ b/distro/systemd/ope=
nvpn-client@=2Eservice=2Ein
@@ -17,6 +17,8 @@
 DeviceAllow=3D/dev/net/tun r=
w
 ProtectSystem=3Dtrue
 ProtectHome=3Dtrue
+ProtectKernelLogs=3Dtrue
+Prot=
ectHostname=3Dtrue
 KillMode=3Dprocess
 
 [Install]
diff --git a/distro/sys=
temd/openvpn-server@=2Eservice=2Ein b/distro/systemd/openvpn-server@=2Eserv=
ice=2Ein
index 3462f33=2E=2Edce2a01 100644
--- a/distro/systemd/openvpn-ser=
ver@=2Eservice=2Ein
+++ b/distro/systemd/openvpn-server@=2Eservice=2Ein
@@ =
-17,6 +17,8 @@
 DeviceAllow=3D/dev/net/tun rw
 ProtectSystem=3Dtrue
 Protec=
tHome=3Dtrue
+ProtectKernelLogs=3Dtrue
+ProtectHostname=3Dtrue
 KillMode=3D=
process
 RestartSec=3D5s
 Restart=3Don-failure

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb75893d1836
Ger=
rit-Change-Number: 2495
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s=
 Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>

--Edv3oCi2inc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">systemd: Protect the kernel log and the host=
 name<br><br>The unit files run OpenVPN as root with a short list of capabi=
lities=2E<br>Without CAP_SYS_ADMIN the sethostname() call is already refuse=
d, but<br>the same setting can still be changed by writing to<br>/proc/sys/=
kernel/hostname and /proc/sys/kernel/domainname, because these<br>files bel=
ong to root=2E When kernel=2Edmesg_restrict is 0 the service can<br>also re=
ad the kernel log=2E<br><br>Set ProtectHostname=3D and ProtectKernelLogs=3D=
 in both unit files=2E OpenVPN<br>itself uses neither of the two=2E Protect=
Hostname=3D needs systemd 242 and<br>ProtectKernelLogs=3D 244, older versio=
ns ignore them=2E<br><br>What changes for scripts and plugins: &quot;dmesg&=
quot; no longer works, also with<br>kernel=2Edmesg_restrict=3D0=2E &quot;sy=
sctl -w kernel=2Ehostname=3D&quot; no longer changes<br>the name, &quot;hos=
tnamectl set-hostname&quot; still does=2E The service has its own<br>copy o=
f the host name: if the host is renamed while a tunnel is running,<br>scrip=
ts and plugins of that tunnel see the old name until the unit is<br>restart=
ed=2E<br><br>If a drop-in sets User=3D, systemd before 255 turns on NoNewPr=
ivileges=3D<br>together with these options, and sudo in a script stops work=
ing=2E The<br>unit files do not set User=3D=2E<br><br>Two related options a=
re left out on purpose:<br><br> - ProtectKernelModules=3D hides /usr/lib/mo=
dules, and then &quot;modprobe tun&quot;<br>   in a script fails even if th=
e driver is built in or already loaded=2E<br>   Loading a module is already=
 refused, CAP_SYS_MODULE is missing=2E<br> - ProtectClock=3D adds &quot;Dev=
iceAllow=3Dchar-rtc r&quot;=2E Because the unit files<br>   have a device l=
ist, that would give the service access to /dev/rtc0,<br>   which it does n=
ot have today=2E Setting the clock is already refused,<br>   CAP_SYS_TIME i=
s missing=2E<br><br>Tested with both units in two virtual machines (systemd=
 255), with and<br>without data channel offload: the tunnel, scripts with s=
udo, chroot,<br>&quot;user nobody&quot; and the auth-pam plugin work as bef=
ore=2E User=3D was tested<br>with systemd 249, 255 and 259=2E<br><br>Assist=
ed-by: Claude Code:claude-opus-5-6<br>Change-Id: I675d231d91ee66db6292f6604=
24fcb75893d1836<br>Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camil=
omendoza=2Edev@outlook=2Ecom&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;n=
oreply@anthropic=2Ecom&gt;<br>Claude-Session: https://claude=2Eai/code/sess=
ion_0194Lx4Qj2w4EgeFxwakRVsr<br>---<br>M distro/systemd/openvpn-client@=2Es=
ervice=2Ein<br>M distro/systemd/openvpn-server@=2Eservice=2Ein<br>2 files c=
hanged, 4 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/95/2495/1</pre><pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/distro/systemd/openvpn-client@=2Eservice=2Ein b/distro/systemd=
/openvpn-client@=2Eservice=2Ein</span><br><span>index 340603e=2E=2E0385111 =
100644</span><br><span>--- a/distro/systemd/openvpn-client@=2Eservice=2Ein<=
/span><br><span>+++ b/distro/systemd/openvpn-client@=2Eservice=2Ein</span><=
br><span>@@ -17,6 +17,8 @@</span><br><span> DeviceAllow=3D/dev/net/tun rw</=
span><br><span> ProtectSystem=3Dtrue</span><br><span> ProtectHome=3Dtrue</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ProtectKernelLogs=3Dtr=
ue</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ProtectHostname=
=3Dtrue</span><br><span> KillMode=3Dprocess</span><br><span> </span><br><sp=
an> [Install]</span><br><span>diff --git a/distro/systemd/openvpn-server@=
=2Eservice=2Ein b/distro/systemd/openvpn-server@=2Eservice=2Ein</span><br><=
span>index 3462f33=2E=2Edce2a01 100644</span><br><span>--- a/distro/systemd=
/openvpn-server@=2Eservice=2Ein</span><br><span>+++ b/distro/systemd/openvp=
n-server@=2Eservice=2Ein</span><br><span>@@ -17,6 +17,8 @@</span><br><span>=
 DeviceAllow=3D/dev/net/tun rw</span><br><span> ProtectSystem=3Dtrue</span>=
<br><span> ProtectHome=3Dtrue</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ProtectKernelLogs=3Dtrue</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ProtectHostname=3Dtrue</span><br><span> KillMode=3Dprocess</=
span><br><span> RestartSec=3D5s</span><br><span> Restart=3Don-failure</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2495?usp=3Demail">change 2495</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2495?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb75893d=
1836 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2495 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2E=
dev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Edv3oCi2inc=--


--===============4836367925322460257==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4836367925322460257==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4836367925322460257==--

