Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9685F606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ATMSNSpB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iLOgjUsF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k0bbnYqg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LH86jJ0E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qEGdgog0F9yUD3AuCiC4PyqNCp9hRaf6fgRdw/5ca2w=; b=ATMSNSpBcZjQjgMPYxm1EiEjMV
	/t5Ew6wnEMbsI6v5wfKWLPMqZ4uoTqTCz9CbDJB6TiKDRJW4HdxYtVLplvrpHPNYbnSs/jPo/YzTz
	Vt8goFORlNcZ+8Gzkki1ymwZR5Sr1DWavOjKb8lu3pKzzJmeOnLAjFPmC0hVq6Rh+6Dw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ691-000000004pz-2O77;
	Thu, 03 Dec 2026 12:42:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ68z-000000004ps-2vLL
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 12:42:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nc56qXg2ernv4s0Jj7NSh2SbfxOYbtEKtpBiP2BNY8E=; b=iLOgjUsF4oe3dvHfLMuDQGMjV3
 zSYwFS8b83O0EerMDczeq3KR/vVfyU1uuAFojV9lKoaoqatSZ6lwRldSxBqSifzOje6GsA2ZRRKS2
 TPvSm2iGm1NQMMvD1BBUejfrbb3Q3LDGX7q1qQdj9FLMvPhFNSltpXKkAQA7eWmyWdIk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nc56qXg2ernv4s0Jj7NSh2SbfxOYbtEKtpBiP2BNY8E=; b=k0bbnYqgRK7Svt5SVSEseHzvIp
 s2EyKXKfKqj5FjsluGmamg5+O8XjQHJK3mS1Mm1/kP+kceN3xyUjxts1JpQULycOI8lyYcUTiY5KN
 mz9UZiqS0KQXws4Lqu737lKzvEpC6EDYvQq9OGORXa1xpMZsOx6gkWff0qOFqOBignR0=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ68x-0000000013y-3ioH for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 12:42:37 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so117884555e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 04:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796301749; x=1796906549; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nc56qXg2ernv4s0Jj7NSh2SbfxOYbtEKtpBiP2BNY8E=;
 b=LH86jJ0E1WDYNYWmufgNzEcMhQi9A38EA8V76Ie9w2iuF5Wl98eA9dok2JkxXA2ecu
 zuIg/kMiBOI0Lig5nb688T9PZUqmx5f8Jnd7hpR8bVPVi3Th9k5UpyeJqRFFRcVIKcmd
 XqyMxdtT/XkrhQ1197EW9a5Rlu48A20v68FRCoIiXLbQZWWdJE3KTWvFMFr3KNYuZ5Gq
 C905NvExrpItTHalyym+QvrqINiHZmolHFyuCC19V9eSMsyRzS+8Dsp+y+Yj93Qnby4H
 pbkZJPI98I1AiTFNUMeCfp7IqU8dtM8E4tYWuwHz94cRHMjXReOFuW35r1t0tiPgM4yI
 XVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796301749; x=1796906549;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nc56qXg2ernv4s0Jj7NSh2SbfxOYbtEKtpBiP2BNY8E=;
 b=2BRqYRBOSvzHG+FZ0fkjJQIpJJqGbbRLpTyF/wd5Ihjr8Rk1BKpttYvaToB1aB2GFM
 zwlQaQjYrhi2csm+4bf5zy9B9beAQi4hTRIRQ90/ZDx2JTHmA/MYkQd5kRM3OTA0bm/o
 9eGe1JxLjllQiM//ljGyJCDv4wfxvxcs6lpH1/g5qDZEoj0xYbKBnEcnvrsscHChHHdp
 TSp+0CqdnYOybAXTT1ROSkTwIVDCl+RMHAFM9Lp58r7dUqMR5lWXUqPOkzcM5lQWzxXf
 3GBoGF1oiCx3nz5gSToaVeUXDPxzjaOosnwP+a4hD3ZcOPHwh8LZm4K+rFAyGodxRH5j
 0C9A==
X-Forwarded-Encrypted: i=1;
 AL+hErEcvmKrVGG9qUMwNSPQeAiRsAlMBjzYg4mx/7B4ts8ZrmkjY3bTdmqkdrDXvy5JBqiTCYCUHCon/fCxZtR6@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+F2Dtg0mat66G8cd2drzituoVh6AKDwXdKLDCsLhg8C0foT/Ax
 DU5yXnkJZq+rsr+AfI8an/OEleH7CYElRQB/UNner7YPfz1MV5Logeyr5sjeAq2HRdCMTc0mFbS
 W6zcIUADQhe97KofovrG5PnW5r57UyEMxBVHUgRXfebupSQazb3AT9a8LBxUvW3Ic8Ju3
X-Gm-Gg: AZFdTZfGtKFfEG+9IbOrPrv19a90MyL62uQWp4bpujwR68UvswSi/ZoH9OEADWT5JvI
 Ifm+Y1KU4sNjyzLLVZ8Pgolbs8/+T4Tb5P4BY+7TvEDKL3ay/p5ycvhk9E94MvyBjNlwz2ODmeL
 Yiz4QqWvd7p5kd5ER9GcHCyhmhmGvpWCYJKETfbldAL4Lx+1Wpd2B7wXXN3Oj/KGR8xKPebvEqe
 3luc63+3XZ9bf1axolDzERMFEIXzbhrNwylVxWu1/CWSGD0OCqAkr/Bd/t9MGI4ojvZmKZRqsIs
 Xr7woyOwCQ80ilX/keBeV1dEiBZOvc+RC/suAsftS1wVUeIeWVL8DRD9S/8FWWgteI5NawVOZY/
 CKb8/DNVy/Xhsc7Ys2hrsl2Gm4riVXlJZ3JR5g6AzMAJ5enjaFzPncL30ZemtiBy+ooALc6t7o6
 PUWZ/IgBWLDpt+T7F3jrG7FHh5bhXTLBm7Z1lw68+W1c6y81VkGCmkG95QDppLpCies/v2ZySUA
 t6lUwI9oEF69+XANIex2bk0z81sU3myJgVcVPOd0c2ZzdO8Amh1IusEZV5wjYauIIAeLMZoLkez
 rQ8NHyLZdri9ShK5pxTWOYFoVVxBQ2r+ClfcmOFp7FL/g23vrdYQjwxL7N5InRKXPdKvvcZVXud
 Eu0QQB/u84ucbv9bhCqC7rJo+YlB5TiSytAk8kymg6x7iNh8d/kLD3MbeWISlhxZFY7jEiN3UEq
 IlBo3e9raH1xE94w==
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id
 5b1f17b1804b1-4bb88785d24mr840228405e9.0.1796301749034; 
 Thu, 03 Dec 2026 04:42:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9065744esm695022345e9.1.2026.12.03.04.42.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:42:28 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 12:42:26 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 29
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: d7915cb3c15028aed5725588d72556482fe6c4d6
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 12:42:26 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9979c568d909a45d0d2612bea9bf90d957b2efd4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ68x-0000000013y-3ioH
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3177121970075059631=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3177121970075059631==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lcqGQj/dM+s="; charset=UTF-8

--lcqGQj/dM+s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Lev Stipakov, Ralf=
 Lici, R=C4=83zvan Cojocaru=2E

Steffan Karger has posted comments on this =
change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742=
?usp=3Demail )

Change subject: probe: Add probe request lookup and the pro=
be-reply decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 29: Code-Review-1

(2 comments)

Commit Message:

https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/2e641508_ed91d307?usp=3Demai=
l :
PS28, Line 26: the window is the caller's too; the server path passes -=
-hand-window=2E
> Right, the follow-up does=2E Rewording to "a follow-up pa=
sses --hand-window on the server path"=2E [=E2=80=A6]
Still not sure why th=
at should be mentioned in this commit message=2E But more important: I'm no=
t sure --hand-windows is the right value to use for that (see comment in fo=
llow-up commit)=2E


File src/openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1742/comment/dd584b92_b1a800c6?usp=3Demail :
PS28, Line =
97: probe_request_find(struct buffer *payload, struct probe_request *req)
>=
 Only _check uses it today, but the find tests call it directly and the nex=
t patch adds a public prob [=E2=80=A6]
Honestly, neither sounds like a conv=
incing argument to keep it=2E But at the same time, let's not dwell on this=
 for too long=2E I guess we'll see a refactor when P_CONTROL_V2 well be use=
d for more than probe replies=2E



-- 
To view, visit https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1742?usp=3Demail
To unsubscribe, or for help writing=
 mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

G=
errit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Num=
ber: 1742
Gerrit-PatchSet: 29
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf =
Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipa=
kov@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-C=
omment-Date: Thu, 03 Dec 2026 12:42:26 +0000
Gerrit-HasComments: Yes
Gerrit=
-Has-Labels: Yes
Comment-In-Reply-To: Lev Stipakov <lstipakov@gmail=2Ecom>
=
Comment-In-Reply-To: Steffan Karger <steffan@karger=2Eme>

--lcqGQj/dM+s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov, Ralf Lici, R=C4=83zv=
an Cojocaru=2E </p>
<p>Steffan Karger has posted comments on this change by=
 Lev Stipakov=2E</p><p>Patch set 29:<span style=3D"border-radius: 3px; disp=
lay: inline-block; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">=
Code-Review -1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1742?usp=3Demail">View Change</a></p><p>2 comments:</p><ul style=3D"=
list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Comm=
it Message:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"mar=
gin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/2e641508_ed91d307?us=
p=3Demail">Patch Set #28, Line 26:</a> <code style=3D"font-family:monospace=
,monospace">the window is the caller&#39;s too; the server path passes --ha=
nd-window=2E</code></p><p><blockquote style=3D"border-left: 1px solid #aaa;=
 margin: 10px 0; padding: 0 10px;">Right, the follow-up does=2E Rewording t=
o &quot;a follow-up passes --hand-window on the server path&quot;=2E [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Still not sure why that should be mentioned in thi=
s commit message=2E But more important: I&#39;m not sure --hand-windows is =
the right value to use for that (see comment in follow-up commit)=2E</p></l=
i></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=
=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/dd584b92_b1a800c6?usp=3Dem=
ail">Patch Set #28, Line 97:</a> <code style=3D"font-family:monospace,monos=
pace">probe_request_find(struct buffer *payload, struct probe_request *req)=
</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10p=
x 0; padding: 0 10px;">Only _check uses it today, but the find tests call i=
t directly and the next patch adds a public prob [=E2=80=A6]</blockquote></=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">Honestly, neither sounds like a convincing argument to keep it=2E But at=
 the same time, let&#39;s not dwell on this for too long=2E I guess we&#39;=
ll see a refactor when P_CONTROL_V2 well be used for more than probe replie=
s=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1742?usp=3Demail">change 1742</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f57=
52e9de810a8c2f68c30 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 1742 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 29 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici=
 &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenh=
eld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Comment-Date: Thu, 03 Dec 2026 12:42:26 +0000 </div>
<div style=3D"disp=
lay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerr=
it-Has-Labels: Yes </div>
<div style=3D"display:none"> Comment-In-Reply-To:=
 Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>=


</body></html>
--lcqGQj/dM+s=--


--===============3177121970075059631==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3177121970075059631==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3177121970075059631==--

