Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B19606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LysUwKdU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JXtaupSr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=S71QsKci;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZMG9sr3z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GqkTQi1bs2VRcaDaCcAea/KwajiI0Fk2jViWPs6xBSw=; b=LysUwKdU4QBW74lwc1t8T5y/88
	peRH6siTuSQmSKWTvZUdP+HwRFwXu7Q6ElzW20fP0W81wlsWLntMjedgWjDqxz5XNC/tK8TDPBvBp
	3MxKPRcwULSO6iwjr/CddMvcMCPCL8DWx5lG6isuRD1ZKT2MzvGr4uoUm3uNQjOf9z6c=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xilPt-000000005UH-1Wtg;
	Wed, 30 Dec 2026 04:36:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xilPs-000000005UB-1vC7
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 04:36:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eN1XEZLmU1elSVKEnVZkPPkW9ipuXp3vQfA1sJvr6H8=; b=JXtaupSrHM6pKtFCFVFjwFJ3lr
 NyVBqg15W3EYtJK3qcUVn5I3HRtueYeOBC8yAsWIbQJpLHLIggCwo3vC95T4DuqAonNSVsD8KcwtN
 BgqET0NSM+H4YqSa2nRpDJmYzxbRRAgEcdJfuM8iR1qEu7zqdo9d6/RDt9ubqaK4/qpg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eN1XEZLmU1elSVKEnVZkPPkW9ipuXp3vQfA1sJvr6H8=; b=S71QsKci/0YL0H2iVdL7CYzTb2
 IqNtBuTDTelBeLPgio/btCO5/2cSZgZiKFpZbNsjxFYDlp/7Ifi4U8dOTMmEWtaRf33O8YLuOYGeJ
 EAZ0/K6qz+0eMfSr0G3gxX/ifLk63l9bxo5WPcZU19ZtgR8u3DcCxFjJLu9E2RQy6GFU=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xilPo-000000004qg-1MBV for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 04:36:00 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so4318721f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 20:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798605350; x=1799210150; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eN1XEZLmU1elSVKEnVZkPPkW9ipuXp3vQfA1sJvr6H8=;
 b=ZMG9sr3zM/KbULp5BILa/qyrdPz7aiSx/EScvJaPA3oGZF8LvQD2SZpB2Wx5pGMrYk
 SUVAh2wpvPHiU9GbmiHeKv3YR5v1owyHuVeeQVYPQvb8+TqOVLscWU0bu/dxJ9BxwlAK
 6qiSqIhptQbIdYZjj4Hee1PURvXFPFLiOsl0sdsqzVEHhyPBS5FE7Ipw3PV1JMaNZDIj
 En9e/ZbgXcuTQ3WRsKnRMRV17BkD2jfxhobMGrDNJupMZhIgXO4kzdLWy+zGhC6+rzni
 xS0hMc04DUJwzfEDhpPcnUypEpB6v0JPWJjyfFczvPDK8yLK4to3H793VAZ3dBgN5UzG
 QJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798605350; x=1799210150;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eN1XEZLmU1elSVKEnVZkPPkW9ipuXp3vQfA1sJvr6H8=;
 b=ZDgUd28pu7fFqyx93W30DOfNqg9ixEFisP76NlAwFE1g9J0xqARw4VmfjBaBOaqPH6
 f1w+1sOZJ/AV2kz3Vj8t25MGSzcMvOUssMtkLGSJ9BMII/k/q5jxvoFkSUvYqG/mzV7e
 QEwqfoNdA6ZkUinzoeV4xGcvvEXJWjMsz2E0aTAQBFkMhSJ1E9mlCrNDCr4DS1294Jls
 TIaJEhUSAsmQMsY2HcVt8rEARq7KbmPg3srzW5hVcCqUfoI0xl4x83c9PhZ0VeQdyRgA
 vDiiSsU57Jr5oOpL/2fkFAO8T7D065mLxDjTrpPCMR3f+4p8y3mB9h6qtpGDu1+ErvVP
 qSJg==
X-Gm-Message-State: AB4q+uHO3S3Hmc8Iv0hOk1lM4+MzMTU1z1CdcYIff4GE8rZerKuHs2D1
 //eMwmc0PiNtkb0XbYrj46xp5CHhJB1XHm2iPTzv2UX3DYfxK8pHGhVRbrX1UgxYMn4bMQUJHoQ
 Aee3mFfHvf/b044H5Dz6VhVRazsQhQ5w8tzrNx4kWIPAcvz5VaYoffMt6ifR3WSKCqGre
X-Gm-Gg: AZFdTZegDWdFbItOfnjOz5s/kYcm7Rsmr5tItEV2t4ftcLNC9gzDmyJIuyCqr0fWCFc
 n3bX7Dtj9MXgZgi4JNwL9r1Z/uPEoxVTzne8Pu4vHGFFHTpyoMaVPYfmGTtuR07DPk1SJpIczOC
 7ZHg17xpLI8vY4T/pofBJrlA3HJPu102/cmY7Wo4r+o7jhec6N58S2cUqEzTicodu78/J2OWdUw
 xrAM6sj2xcgZJ7eZbOu+E2LmBb5ngQn2IJS9KbD2RYupu/FsV+Tgj33svIvES/fEa7QornzW0qR
 bTVCKg4hT5QH7YLiudsWEKIoRZ6A0gl5sBXfAr/TlIJg6Sdtc8KFQ9y1marJd97CigKto/Y8/OS
 28mCl/gwpDlKnX1++/JzClOGPdyPzxK2FJpzXeVf6JfExkJmhByFBmZ/Lea0gNltpH7QFYSDElc
 KIoXamX0Sj6A4dPsexLKWZxsKlEhslBVSlKA0lkOsGFDalYxK5YN7xFvxEsAUnHkAB21atkjd5y
 eWxKk9FDcnwk/cMAiBoPDxjEfwoJUlNwW2+BktivMZo0IlCyn50XQuPmTukjQZVeRPV2ZYVlADe
 qUj6ndF/DH/obbhrSO0lhkejdALIcugRGHfjtckVWLd/5MjLwID2Azl2ftmSwACICMGOnfr4xV9
 DaNJhRw0Ag5lV0Y9Mw+CwdLmQuPEkD08tZu12pkKU3Rzamyn/mghPM35ASi87PRAQFb7QZJSSUK
 rFnVoMR2tMzW2J5PORqiFAlre6nK/lStSWdYSEU1djeUpngMwR57Y8wFBksVw=
X-Received: by 2002:a05:6000:1841:b0:4f1:5073:fc3 with SMTP id
 ffacd0b85a97d-4f15073133cmr27117860f8f.21.1798605349448; 
 Tue, 29 Dec 2026 20:35:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm49325631f8f.7.2026.12.29.20.35.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:35:49 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 04:35:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ide614435b233911582577eedb5e8a53ceb5850d3
X-Gerrit-Change-Number: 2505
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2505?usp=email>
X-Gerrit-Commit: 157fb3081cf953c2f31695612764d2cbeaa769ca
In-Reply-To: <gerrit.1798583696000.Ide614435b233911582577eedb5e8a53ceb5850d3@gerrit.openvpn.net>
References: <gerrit.1798583696000.Ide614435b233911582577eedb5e8a53ceb5850d3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzNjk2MDAwLklkZTYxNDQzNWIyMzM5MTE1ODI1NzdlZWRiNWU4YTUzY2ViNTg1MGQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <425651f072096e48f086b7a938b5b72dc83ad2a7-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xilPo-000000004qg-1MBV
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: constrain a
 pushed route metric to a non-negative integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7116668969992313209=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7116668969992313209==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rqaP/c/CR10="; charset=UTF-8

--rqaP/c/CR10=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2505?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: options: constrain a pushed route metric to a non-n=
egative integer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

options: constrain a pushed route metric to a non-negative integer

A =
route metric comes from the server, through "route" and "route-ipv6"
in a p=
ush reply=2E init_route() and init_route_ipv6() read it with atoi(),
which =
reports no error for a string that does not fit an int: on the
measured gli=
bc build the value is taken modulo 2^32 and stored=2E The
"< 0" check that =
follows catches the half of those that land on a
negative number and misses=
 the rest=2E

Measured with a server and a client of this tree talking over=
 loopback,
--dev null and --route-noexec, with the stored metric printed fr=
om
init_route(); three runs of each case:

  pushed metric   stored before =
   route taken
  42              42               yes
  2147483647      214=
7483647       yes
  2147483648      -2147483648      no, "must be >=3D 0"
 =
 4294967296      0                yes, with a metric of 0

Same results for=
 route-ipv6=2E The last line is the one that matters: the
client accepts th=
e route into its route list with a metric of 0, which is
not the metric the=
 server asked for, and nothing reports the difference=2E

valid_integer() i=
s already in options_util=2Ec and already used for pushed
values elsewhere=
=2E It rejects trailing garbage and anything outside the
int range instead =
of wrapping it=2E The message now says what is actually
required, since "mu=
st be >=3D 0" does not describe "4294967296"=2E

With this change the same =
24 runs turn down 2147483648 and 4294967296 in
all three iterations of both=
 families, accept 42 and 2147483647, and the
tunnel still comes up in all o=
f them=2E

networking_testdriver builds route=2Ec, so it needs options_util=
=2Ec for
valid_integer()=2E Extend test_route=2Ec to exercise both public r=
oute-list
parsers with eight metrics each: three valid values and five inva=
lid
values=2E Numeric address stubs keep resolution local, and linker wrapp=
ers
for net_route_v4_best_gw() and net_route_v6_best_gw() keep the tests fr=
om
consulting the host routing table=2E

The route suite passes 6/6 in each=
 of four patched runs (including the
initial run) and each of three final r=
estored runs=2E Reverting only route=2Ec
makes the IPv4 and IPv6 metric tes=
ts fail at 4294967296, leaving 4/6
passing=2E make check passes all 17 unit=
 tests; the system suite has 2
passes, 3 skips and no failures=2E clang-for=
mat and git diff --check pass,
and the patched and reverted route-test buil=
ds both emit zero compiler
warnings=2E

Change-Id: Ide614435b233911582577ee=
db5e8a53ceb5850d3
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assisted=
-by: Claude Code:claude-opus-5
---
A =2Ebuild-history
M src/openvpn/route=
=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
M tests/unit_tests/openvpn/te=
st_route=2Ec
4 files changed, 170 insertions(+), 16 deletions(-)


  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/05/2505/2

diff =
--git a/=2Ebuild-history b/=2Ebuild-history
new file mode 100644
index 0000=
000=2E=2Ef6f2c44
--- /dev/null
+++ b/=2Ebuild-history
@@ -0,0 +1,2 @@
+[202=
6-12-30 13:31:19] exit=3D0 cmd=3Dgit checkout -q -B ps2/route-metric gerrit=
/master && git log --oneline -1 && for p in route-metric-and-tests=2Epatch =
test-harness=2Epatch; do printf "%s: " "$p"; if git apply --check =2E=2E/=
=2E=2E/drafts/openvpn-route-metric-2026-12-30/$p 2>/dev/null; then echo "=
=EC=A0=81=EC=9A=A9 =EA=B0=80=EB=8A=A5"; else echo "=EC=95=88 =EB=A7=9E=EC=
=9D=8C"; git apply --check =2E=2E/=2E=2E/drafts/openvpn-route-metric-2026-1=
2-30/$p 2>&1 | head -3; fi; done
+[2026-12-30 13:31:29] exit=3D0 cmd=3Dgit =
diff --stat && echo "=3D=3D=3D =EA=B0=81 =ED=8C=A8=EC=B9=98=EA=B0=80 =EA=B1=
=B4=EB=93=9C=EB=A6=AC=EB=8A=94 =ED=8C=8C=EC=9D=BC =3D=3D=3D" && for p in ro=
ute-metric-and-tests=2Epatch test-harness=2Epatch; do echo "-- $p"; grep '^=
+++ ' =2E=2E/=2E=2E/drafts/openvpn-route-metric-2026-12-30/$p; done
diff --=
git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
index f77d55a=2E=2Ee8da=
1d4 100644
--- a/src/openvpn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -42,6=
 +42,7 @@
 #include "options=2Eh"
 #include "networking=2Eh"
 #include "int=
eger=2Eh"
+#include "options_util=2Eh"
 #include "resolve=2Eh"
 
 #include =
"memdbg=2Eh"
@@ -398,13 +399,15 @@
     r->metric =3D 0;
     if (is_route_=
parm_defined(ro->metric))
     {
-        r->metric =3D atoi(ro->metric);
-=
        if (r->metric < 0)
+        if (!valid_integer(ro->metric, true))
 =
        {
-            msg(M_WARN, PACKAGE_NAME " ROUTE: route metric for n=
etwork %s (%s) must be >=3D 0",
+            msg(M_WARN,
+                P=
ACKAGE_NAME " ROUTE: route metric for network %s (%s) must be a"
+         =
                    " non-negative integer",
                 ro->network, =
ro->metric);
             goto fail;
         }
+        r->metric =3D atoi=
(ro->metric);
         r->flags |=3D RT_METRIC_DEFINED;
     }
     else if=
 (rl->spec=2Eflags & RTSA_DEFAULT_METRIC)
@@ -455,13 +458,15 @@
     r6->me=
tric =3D -1;
     if (is_route_parm_defined(r6o->metric))
     {
-        r=
6->metric =3D atoi(r6o->metric);
-        if (r6->metric < 0)
+        if (=
!valid_integer(r6o->metric, true))
         {
-            msg(M_WARN, PACK=
AGE_NAME " ROUTE: route metric for network %s (%s) must be >=3D 0",
+      =
      msg(M_WARN,
+                PACKAGE_NAME " ROUTE: route metric for n=
etwork %s (%s) must be a"
+                             " non-negative inte=
ger",
                 r6o->prefix, r6o->metric);
             goto fail;
 =
        }
+        r6->metric =3D atoi(r6o->metric);
         r6->flags |=
=3D RT_METRIC_DEFINED;
     }
     else if (rl6->spec_flags & RTSA_DEFAULT_=
METRIC)
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_te=
sts/openvpn/Makefile=2Eam
index de498d2=2E=2E80e96c0 100644
--- a/tests/uni=
t_tests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
=
@@ -229,12 +229,15 @@
 	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat =
-I$(top_srcdir)/src/openvpn \
 	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)
 ne=
tworking_testdriver_LDFLAGS =3D @TEST_LDFLAGS@ -L$(top_srcdir)/src/openvpn =
\
-	$(OPTIONAL_CRYPTO_LIBS)
+	$(OPTIONAL_CRYPTO_LIBS) \
+	-Wl,--wrap=3Dnet_=
route_v4_best_gw \
+	-Wl,--wrap=3Dnet_route_v6_best_gw
 networking_testdriv=
er_SOURCES =3D test_networking=2Ec mock_msg=2Ec \
 	test_route=2Ec test_rou=
te=2Eh test_common=2Eh \
 	mock_management=2Ec \
 	$(top_srcdir)/src/compat=
/compat-strlcpy=2Ec \
 	$(top_srcdir)/src/openvpn/networking_sitnl=2Ec \
+	=
$(top_srcdir)/src/openvpn/options_util=2Ec \
 	$(top_srcdir)/src/openvpn/ro=
ute=2Ec \
 	$(top_srcdir)/src/openvpn/env_set=2Ec \
 	$(top_srcdir)/src/ope=
nvpn/run_command=2Ec \
diff --git a/tests/unit_tests/openvpn/test_route=2Ec=
 b/tests/unit_tests/openvpn/test_route=2Ec
index 3cfee9b=2E=2E691b9cf 10064=
4
--- a/tests/unit_tests/openvpn/test_route=2Ec
+++ b/tests/unit_tests/open=
vpn/test_route=2Ec
@@ -30,13 +30,12 @@
 
 #include "route=2Eh"
 #include "n=
etworking=2Eh"
+#include "resolve=2Eh"
+#include "socket=2Eh"
 
 #include "=
test_route=2Eh"
 
-/* Stubs for functions route=2Ec references but that no =
test here reaches=2E
- * They assert rather than return quietly, so a test =
straying onto one
- * fails loudly instead of silently doing nothing=2E
- *=
/
+/* Fail loudly if a test strays onto argument-list handling=2E */
 struc=
t argv
 argv_new(void)
 {
@@ -55,16 +54,45 @@
 get_ipv6_addr(const char *pr=
efix_str, struct in6_addr *network, unsigned int *netbits,
               m=
sglvl_t msglevel)
 {
-    assert_true(0);
-    return false;
+    char addr=
ess[INET6_ADDRSTRLEN];
+    const char *slash =3D strchr(prefix_str, '/');
=
+    size_t address_len;
+
+    if (!slash)
+    {
+        return false;
+=
    }
+    address_len =3D (size_t)(slash - prefix_str);
+    if (address_l=
en =3D=3D 0 || address_len >=3D sizeof(address))
+    {
+        return fal=
se;
+    }
+    memcpy(address, prefix_str, address_len);
+    address[addr=
ess_len] =3D '\0';
+
+    char *end =3D NULL;
+    unsigned long bits =3D s=
trtoul(slash + 1, &end, 10);
+    if (!end || *end || bits > 128 || inet_pt=
on(AF_INET6, address, network) !=3D 1)
+    {
+        return false;
+    }=

+    *netbits =3D (unsigned int)bits;
+    return true;
 }
 
 in_addr_t
 g=
etaddr(unsigned int flags, const char *hostname, int resolve_retry, bool *s=
ucceeded,
         struct signal_info *sig_info)
 {
-    assert_true(0);
- =
   return 0;
+    struct in_addr address;
+
+    if (inet_pton(AF_INET, hos=
tname, &address) !=3D 1)
+    {
+        *succeeded =3D false;
+        ret=
urn 0;
+    }
+    *succeeded =3D true;
+    return flags & GETADDR_HOST_OR=
DER ? ntohl(address=2Es_addr) : address=2Es_addr;
 }
 
 int
@@ -72,10 +100,=
44 @@
                     int resolve_retry_seconds, struct signal_info *s=
ig_info, int ai_family,
                     struct addrinfo **res)
 {
-   =
 assert_true(0);
+    struct addrinfo *ai =3D calloc(1, sizeof(*ai));
+    =
struct sockaddr_in *address =3D calloc(1, sizeof(*address));
+
+    if (!ai=
 || !address)
+    {
+        free(ai);
+        free(address);
+        re=
turn EAI_MEMORY;
+    }
+    if (inet_pton(AF_INET, hostname, &address->sin=
_addr) !=3D 1)
+    {
+        free(ai);
+        free(address);
+        r=
eturn EAI_NONAME;
+    }
+
+    address->sin_family =3D AF_INET;
+    ai->a=
i_family =3D AF_INET;
+    ai->ai_addrlen =3D sizeof(*address);
+    ai->ai=
_addr =3D (struct sockaddr *)address;
+    *res =3D ai;
     return 0;
 }
 =

+int
+__wrap_net_route_v4_best_gw(openvpn_net_ctx_t *ctx, const in_addr_t =
*dst, in_addr_t *best_gw,
+                            openvpn_net_iface_t =
*best_iface)
+{
+    return -1;
+}
+
+int
+__wrap_net_route_v6_best_gw(open=
vpn_net_ctx_t *ctx, const struct in6_addr *dst,
+                          =
  struct in6_addr *best_gw, openvpn_net_iface_t *best_iface)
+{
+    return=
 -1;
+}
+
 struct signal_info siginfo_static; /* GLOBAL */
 
 int
@@ -166,1=
1 +228,93 @@
     assert_clear_host_bits("2001:db8::1", 0, "::");
 }
 
+str=
uct metric_case
+{
+    const char *text;
+    bool valid;
+    int value;
=
+};
+
+static const struct metric_case metric_cases[] =3D {
+    { "0", tru=
e, 0 },
+    { "42", true, 42 },
+    { "2147483647", true, INT_MAX },
+   =
 { "-1", false, 0 },
+    { "2147483648", false, 0 },
+    { "4294967296", =
false, 0 },
+    { "42junk", false, 0 },
+    { "999999999999999999999", fa=
lse, 0 },
+};
+
+static void
+test_route_metric(void **state)
+{
+    for (=
size_t i =3D 0; i < sizeof(metric_cases) / sizeof(metric_cases[0]); i++)
+ =
   {
+        const struct metric_case *test =3D &metric_cases[i];
+       =
 struct route_option option =3D {
+            =2Enetwork =3D "192=2E0=2E2=
=2E1",
+            =2Egateway =3D "192=2E0=2E2=2E254",
+            =2Etab=
le_id =3D NET_ROUTE_TABLE_DEFAULT,
+            =2Emetric =3D test->text,
+=
        };
+        struct route_option_list options =3D { =2Eroutes =3D &o=
ption };
+        struct route_list routes =3D { 0 };
+
+        bool valid=
 =3D init_route_list(&routes, &options, NULL, 0, IPV4_INVALID_ADDR, NULL, N=
ULL);
+        assert_int_equal(valid, test->valid);
+        if (test->val=
id)
+        {
+            assert_non_null(routes=2Eroutes);
+            =
assert_int_equal(routes=2Eroutes->metric, test->value);
+            assert=
_true(routes=2Eroutes->flags & RT_METRIC_DEFINED);
+        }
+        else=

+        {
+            assert_null(routes=2Eroutes);
+        }
+        =
gc_free(&routes=2Egc);
+    }
+}
+
+static void
+test_route_ipv6_metric(voi=
d **state)
+{
+    for (size_t i =3D 0; i < sizeof(metric_cases) / sizeof(m=
etric_cases[0]); i++)
+    {
+        const struct metric_case *test =3D &m=
etric_cases[i];
+        struct route_ipv6_option option =3D {
+           =
 =2Eprefix =3D "2001:db8::1/128",
+            =2Egateway =3D "2001:db8::25=
4",
+            =2Etable_id =3D NET_ROUTE_TABLE_DEFAULT,
+            =2Em=
etric =3D test->text,
+        };
+        struct route_ipv6_option_list op=
tions =3D { =2Eroutes_ipv6 =3D &option };
+        struct route_ipv6_list r=
outes =3D { 0 };
+
+        bool valid =3D init_route_ipv6_list(&routes, &o=
ptions, NULL, -1, NULL, NULL, NULL);
+        assert_int_equal(valid, test-=
>valid);
+        if (test->valid)
+        {
+            assert_non_null(=
routes=2Eroutes_ipv6);
+            assert_int_equal(routes=2Eroutes_ipv6->=
metric, test->value);
+            assert_true(routes=2Eroutes_ipv6->flags =
& RT_METRIC_DEFINED);
+        }
+        else
+        {
+            asse=
rt_null(routes=2Eroutes_ipv6);
+        }
+        gc_free(&routes=2Egc);
+=
    }
+}
+
 static const struct CMUnitTest route_test_list[] =3D {
     cmo=
cka_unit_test(test_is_special_addr),
     cmocka_unit_test(test_netmask_to_=
netbits),
     cmocka_unit_test(test_netmask_to_netbits2),
     cmocka_unit=
_test(test_route_ipv6_clear_host_bits),
+    cmocka_unit_test(test_route_me=
tric),
+    cmocka_unit_test(test_route_ipv6_metric),
 };
 
 int

-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2505?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ide614435b233911582577eed=
b5e8a53ceb5850d3
Gerrit-Change-Number: 2505
Gerrit-PatchSet: 2
Gerrit-Owner=
: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--rqaP/c/CR10=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi <strong>uploaded p=
atch set #2</strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2505?usp=3Demail">View Change</a></p><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
options: constrain a pushed route metric to a non-negative integer<br><br>A=
 route metric comes from the server, through &quot;route&quot; and &quot;ro=
ute-ipv6&quot;<br>in a push reply=2E init_route() and init_route_ipv6() rea=
d it with atoi(),<br>which reports no error for a string that does not fit =
an int: on the<br>measured glibc build the value is taken modulo 2^32 and s=
tored=2E The<br>&quot;&lt; 0&quot; check that follows catches the half of t=
hose that land on a<br>negative number and misses the rest=2E<br><br>Measur=
ed with a server and a client of this tree talking over loopback,<br>--dev =
null and --route-noexec, with the stored metric printed from<br>init_route(=
); three runs of each case:<br><br>  pushed metric   stored before    route=
 taken<br>  42              42               yes<br>  2147483647      21474=
83647       yes<br>  2147483648      -2147483648      no, &quot;must be &gt=
;=3D 0&quot;<br>  4294967296      0                yes, with a metric of 0<=
br><br>Same results for route-ipv6=2E The last line is the one that matters=
: the<br>client accepts the route into its route list with a metric of 0, w=
hich is<br>not the metric the server asked for, and nothing reports the dif=
ference=2E<br><br>valid_integer() is already in options_util=2Ec and alread=
y used for pushed<br>values elsewhere=2E It rejects trailing garbage and an=
ything outside the<br>int range instead of wrapping it=2E The message now s=
ays what is actually<br>required, since &quot;must be &gt;=3D 0&quot; does =
not describe &quot;4294967296&quot;=2E<br><br>With this change the same 24 =
runs turn down 2147483648 and 4294967296 in<br>all three iterations of both=
 families, accept 42 and 2147483647, and the<br>tunnel still comes up in al=
l of them=2E<br><br>networking_testdriver builds route=2Ec, so it needs opt=
ions_util=2Ec for<br>valid_integer()=2E Extend test_route=2Ec to exercise b=
oth public route-list<br>parsers with eight metrics each: three valid value=
s and five invalid<br>values=2E Numeric address stubs keep resolution local=
, and linker wrappers<br>for net_route_v4_best_gw() and net_route_v6_best_g=
w() keep the tests from<br>consulting the host routing table=2E<br><br>The =
route suite passes 6/6 in each of four patched runs (including the<br>initi=
al run) and each of three final restored runs=2E Reverting only route=2Ec<b=
r>makes the IPv4 and IPv6 metric tests fail at 4294967296, leaving 4/6<br>p=
assing=2E make check passes all 17 unit tests; the system suite has 2<br>pa=
sses, 3 skips and no failures=2E clang-format and git diff --check pass,<br=
>and the patched and reverted route-test builds both emit zero compiler<br>=
warnings=2E<br><br>Change-Id: Ide614435b233911582577eedb5e8a53ceb5850d3<br>=
Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Clau=
de Code:claude-opus-5<br>---<br>A =2Ebuild-history<br>M src/openvpn/route=
=2Ec<br>M tests/unit_tests/openvpn/Makefile=2Eam<br>M tests/unit_tests/open=
vpn/test_route=2Ec<br>4 files changed, 170 insertions(+), 16 deletions(-)<b=
r><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/05/2505/2</pre><pre style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;"><span>diff --git a/=2Ebuild-history b/=2Ebuild-=
history</span><br><span>new file mode 100644</span><br><span>index 0000000=
=2E=2Ef6f2c44</span><br><span>--- /dev/null</span><br><span>+++ b/=2Ebuild-=
history</span><br><span>@@ -0,0 +1,2 @@</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+[2026-12-30 13:31:19] exit=3D0 cmd=3Dgit checkout -q -B=
 ps2/route-metric gerrit/master &amp;&amp; git log --oneline -1 &amp;&amp; =
for p in route-metric-and-tests=2Epatch test-harness=2Epatch; do printf &qu=
ot;%s: &quot; &quot;$p&quot;; if git apply --check =2E=2E/=2E=2E/drafts/ope=
nvpn-route-metric-2026-12-30/$p 2&gt;/dev/null; then echo &quot;=EC=A0=81=
=EC=9A=A9 =EA=B0=80=EB=8A=A5&quot;; else echo &quot;=EC=95=88 =EB=A7=9E=EC=
=9D=8C&quot;; git apply --check =2E=2E/=2E=2E/drafts/openvpn-route-metric-2=
026-12-30/$p 2&gt;&amp;1 | head -3; fi; done</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+[2026-12-30 13:31:29] exit=3D0 cmd=3Dgit diff --st=
at &amp;&amp; echo &quot;=3D=3D=3D =EA=B0=81 =ED=8C=A8=EC=B9=98=EA=B0=80 =
=EA=B1=B4=EB=93=9C=EB=A6=AC=EB=8A=94 =ED=8C=8C=EC=9D=BC =3D=3D=3D&quot; &am=
p;&amp; for p in route-metric-and-tests=2Epatch test-harness=2Epatch; do ec=
ho &quot;-- $p&quot;; grep &#39;^+++ &#39; =2E=2E/=2E=2E/drafts/openvpn-rou=
te-metric-2026-12-30/$p; done</span><br><span>diff --git a/src/openvpn/rout=
e=2Ec b/src/openvpn/route=2Ec</span><br><span>index f77d55a=2E=2Ee8da1d4 10=
0644</span><br><span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b/src/=
openvpn/route=2Ec</span><br><span>@@ -42,6 +42,7 @@</span><br><span> #inclu=
de &quot;options=2Eh&quot;</span><br><span> #include &quot;networking=2Eh&q=
uot;</span><br><span> #include &quot;integer=2Eh&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;options_util=2Eh&quot;</s=
pan><br><span> #include &quot;resolve=2Eh&quot;</span><br><span> </span><br=
><span> #include &quot;memdbg=2Eh&quot;</span><br><span>@@ -398,13 +399,15 =
@@</span><br><span>     r-&gt;metric =3D 0;</span><br><span>     if (is_rou=
te_parm_defined(ro-&gt;metric))</span><br><span>     {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        r-&gt;metric =3D atoi(ro-&gt;metri=
c);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (r-&gt;=
metric &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (!valid_integer(ro-&gt;metric, true))</span><br><span>         {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_WARN, PA=
CKAGE_NAME &quot; ROUTE: route metric for network %s (%s) must be &gt;=3D 0=
&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
msg(M_WARN,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        PACKAGE_NAME &quot; ROUTE: route metric for network %s (%s) must be=
 a&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                  &quot; non-negative integer&quot;,</span><br><span>      =
           ro-&gt;network, ro-&gt;metric);</span><br><span>             got=
o fail;</span><br><span>         }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        r-&gt;metric =3D atoi(ro-&gt;metric);</span><br><spa=
n>         r-&gt;flags |=3D RT_METRIC_DEFINED;</span><br><span>     }</span=
><br><span>     else if (rl-&gt;spec=2Eflags &amp; RTSA_DEFAULT_METRIC)</sp=
an><br><span>@@ -455,13 +458,15 @@</span><br><span>     r6-&gt;metric =3D -=
1;</span><br><span>     if (is_route_parm_defined(r6o-&gt;metric))</span><b=
r><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 r6-&gt;metric =3D atoi(r6o-&gt;metric);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        if (r6-&gt;metric &lt; 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!valid_integer(r6o-&gt;metric=
, true))</span><br><span>         {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            msg(M_WARN, PACKAGE_NAME &quot; ROUTE: route metr=
ic for network %s (%s) must be &gt;=3D 0&quot;,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            msg(M_WARN,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                PACKAGE_NAME &quot; ROUTE=
: route metric for network %s (%s) must be a&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                             &quot; non-nega=
tive integer&quot;,</span><br><span>                 r6o-&gt;prefix, r6o-&g=
t;metric);</span><br><span>             goto fail;</span><br><span>        =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r6-&gt;me=
tric =3D atoi(r6o-&gt;metric);</span><br><span>         r6-&gt;flags |=3D R=
T_METRIC_DEFINED;</span><br><span>     }</span><br><span>     else if (rl6-=
&gt;spec_flags &amp; RTSA_DEFAULT_METRIC)</span><br><span>diff --git a/test=
s/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam=
</span><br><span>index de498d2=2E=2E80e96c0 100644</span><br><span>--- a/te=
sts/unit_tests/openvpn/Makefile=2Eam</span><br><span>+++ b/tests/unit_tests=
/openvpn/Makefile=2Eam</span><br><span>@@ -229,12 +229,15 @@</span><br><spa=
n> 	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/=
openvpn \</span><br><span> 	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)</span><=
br><span> networking_testdriver_LDFLAGS =3D @TEST_LDFLAGS@ -L$(top_srcdir)/=
src/openvpn \</span><br><span style=3D"color: hsl(0, 100%, 40%);">-	$(OPTIO=
NAL_CRYPTO_LIBS)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(=
OPTIONAL_CRYPTO_LIBS) \</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+	-Wl,--wrap=3Dnet_route_v4_best_gw \</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+	-Wl,--wrap=3Dnet_route_v6_best_gw</span><br><span> ne=
tworking_testdriver_SOURCES =3D test_networking=2Ec mock_msg=2Ec \</span><b=
r><span> 	test_route=2Ec test_route=2Eh test_common=2Eh \</span><br><span> =
	mock_management=2Ec \</span><br><span> 	$(top_srcdir)/src/compat/compat-st=
rlcpy=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/networking_sitnl=2E=
c \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/s=
rc/openvpn/options_util=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/r=
oute=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/env_set=2Ec \</span>=
<br><span> 	$(top_srcdir)/src/openvpn/run_command=2Ec \</span><br><span>dif=
f --git a/tests/unit_tests/openvpn/test_route=2Ec b/tests/unit_tests/openvp=
n/test_route=2Ec</span><br><span>index 3cfee9b=2E=2E691b9cf 100644</span><b=
r><span>--- a/tests/unit_tests/openvpn/test_route=2Ec</span><br><span>+++ b=
/tests/unit_tests/openvpn/test_route=2Ec</span><br><span>@@ -30,13 +30,12 @=
@</span><br><span> </span><br><span> #include &quot;route=2Eh&quot;</span><=
br><span> #include &quot;networking=2Eh&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &quot;resolve=2Eh&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket=2Eh&quot;</spa=
n><br><span> </span><br><span> #include &quot;test_route=2Eh&quot;</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Stubs for=
 functions route=2Ec references but that no test here reaches=2E</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- * They assert rather than retur=
n quietly, so a test straying onto one</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- * fails loudly instead of silently doing nothing=2E</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Fail loudly if a test strays onto argu=
ment-list handling=2E */</span><br><span> struct argv</span><br><span> argv=
_new(void)</span><br><span> {</span><br><span>@@ -55,16 +54,45 @@</span><br=
><span> get_ipv6_addr(const char *prefix_str, struct in6_addr *network, uns=
igned int *netbits,</span><br><span>               msglvl_t msglevel)</span=
><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    asse=
rt_true(0);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return=
 false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char add=
ress[INET6_ADDRSTRLEN];</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const char *slash =3D strchr(prefix_str, &#39;/&#39;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    size_t address_len;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (!slash)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        return false;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  address_len =3D (size_t)(slash - prefix_str);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (address_len =3D=3D 0 || address_len &gt=
;=3D sizeof(address))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        retu=
rn false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(address, pref=
ix_str, address_len);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    address[address_len] =3D &#39;\0&#39;;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    char *end =3D NULL;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    unsigned long bits =3D strtoul(slash + 1, &amp;end, 10);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!end || *end || =
bits &gt; 128 || inet_pton(AF_INET6, address, network) !=3D 1)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        return false;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    *netbits =3D (unsigned int)bits;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><span> }</span=
><br><span> </span><br><span> in_addr_t</span><br><span> getaddr(unsigned i=
nt flags, const char *hostname, int resolve_retry, bool *succeeded,</span><=
br><span>         struct signal_info *sig_info)</span><br><span> {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(0);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    return 0;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct in_addr address;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (inet_pton(AF_INET, hostname, &amp;address=
) !=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        *succeeded =3D f=
alse;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return=
 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    *succeeded =3D true;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return flags &amp; GE=
TADDR_HOST_ORDER ? ntohl(address=2Es_addr) : address=2Es_addr;</span><br><s=
pan> }</span><br><span> </span><br><span> int</span><br><span>@@ -72,10 +10=
0,44 @@</span><br><span>                     int resolve_retry_seconds, str=
uct signal_info *sig_info, int ai_family,</span><br><span>                 =
    struct addrinfo **res)</span><br><span> {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    assert_true(0);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct addrinfo *ai =3D calloc(1, sizeof(*ai));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct sockaddr=
_in *address =3D calloc(1, sizeof(*address));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (!ai || !address)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      free(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    free(address);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return EAI_MEMORY;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (=
inet_pton(AF_INET, hostname, &amp;address-&gt;sin_addr) !=3D 1)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        free(ai);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        free(address);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        return EAI_NONAME;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    address-&gt;sin_family =3D AF_INET;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    ai-&gt;ai_family =3D AF_INET;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ai-&gt;ai_addrlen =3D sizeof(*ad=
dress);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ai-&gt;a=
i_addr =3D (struct sockaddr *)address;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    *res =3D ai;</span><br><span>     return 0;</span><b=
r><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+__wrap_=
net_route_v4_best_gw(openvpn_net_ctx_t *ctx, const in_addr_t *dst, in_addr_=
t *best_gw,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                    openvpn_net_iface_t *best_iface)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return -1;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+__wrap_net_route_v6_best_gw(openvpn_net_c=
tx_t *ctx, const struct in6_addr *dst,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                            struct in6_addr *best_gw, op=
envpn_net_iface_t *best_iface)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct signa=
l_info siginfo_static; /* GLOBAL */</span><br><span> </span><br><span> int<=
/span><br><span>@@ -166,11 +228,93 @@</span><br><span>     assert_clear_hos=
t_bits(&quot;2001:db8::1&quot;, 0, &quot;::&quot;);</span><br><span> }</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct=
 metric_case</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *text;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool valid;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    int value;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static const struct metric_case metric_cases[] =3D {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    { &quot;0&quot;, true, 0 },</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;42&quot;, t=
rue, 42 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &qu=
ot;2147483647&quot;, true, INT_MAX },</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    { &quot;-1&quot;, false, 0 },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    { &quot;2147483648&quot;, false, 0 },=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;4294967=
296&quot;, false, 0 },</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    { &quot;42junk&quot;, false, 0 },</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    { &quot;999999999999999999999&quot;, false, 0 },</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+test_route_metric(void **state)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    for (size_t i =3D 0; i &lt; sizeof(metric_cases) / sizeof(metric_ca=
ses[0]); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct=
 metric_case *test =3D &amp;metric_cases[i];</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        struct route_option option =3D {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            =2Enetwork =3D &q=
uot;192=2E0=2E2=2E1&quot;,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            =2Egateway =3D &quot;192=2E0=2E2=2E254&quot;,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            =2Etable_id =3D NE=
T_ROUTE_TABLE_DEFAULT,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            =2Emetric =3D test-&gt;text,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        struct route_option_list options =3D { =2Eroutes =3D=
 &amp;option };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    struct route_list routes =3D { 0 };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        bool valid =3D init_route_list(&amp;routes, &amp;options, NULL, 0,=
 IPV4_INVALID_ADDR, NULL, NULL);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        assert_int_equal(valid, test-&gt;valid);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (test-&gt;valid)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            assert_non_null(routes=
=2Eroutes);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    assert_int_equal(routes=2Eroutes-&gt;metric, test-&gt;value);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            assert_true(route=
s=2Eroutes-&gt;flags &amp; RT_METRIC_DEFINED);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        else</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            assert_null(routes=2Eroutes);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        gc_free(&amp;routes=2Egc);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+test_route_ipv6_metric(void **st=
ate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; s=
izeof(metric_cases) / sizeof(metric_cases[0]); i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        const struct metric_case *test =3D &amp;metric_=
cases[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        st=
ruct route_ipv6_option option =3D {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            =2Eprefix =3D &quot;2001:db8::1/128&quot;,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            =2Egateway =
=3D &quot;2001:db8::254&quot;,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            =2Etable_id =3D NET_ROUTE_TABLE_DEFAULT,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            =2Emetric =3D test-=
&gt;text,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct rout=
e_ipv6_option_list options =3D { =2Eroutes_ipv6 =3D &amp;option };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        struct route_ipv6_li=
st routes =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        bool valid=
 =3D init_route_ipv6_list(&amp;routes, &amp;options, NULL, -1, NULL, NULL, =
NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        asser=
t_int_equal(valid, test-&gt;valid);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (test-&gt;valid)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            assert_non_null(routes=2Eroutes_ipv6);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            assert_int_equal(r=
outes=2Eroutes_ipv6-&gt;metric, test-&gt;value);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            assert_true(routes=2Eroutes_ipv6-&=
gt;flags &amp; RT_METRIC_DEFINED);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
assert_null(routes=2Eroutes_ipv6);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        gc_free(&amp;routes=2Egc);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span> static const struct CMUnitTest route_test_list[] =3D {</span><br><spa=
n>     cmocka_unit_test(test_is_special_addr),</span><br><span>     cmocka_=
unit_test(test_netmask_to_netbits),</span><br><span>     cmocka_unit_test(t=
est_netmask_to_netbits2),</span><br><span>     cmocka_unit_test(test_route_=
ipv6_clear_host_bits),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    cmocka_unit_test(test_route_metric),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    cmocka_unit_test(test_route_ipv6_metric),</span=
><br><span> };</span><br><span> </span><br><span> int</span><br></pre><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2505?usp=
=3Demail">change 2505</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2505?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: Ide614435b233911582577eedb5e8a53ceb5850d3 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2505 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body><=
/html>
--rqaP/c/CR10=--


--===============7116668969992313209==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7116668969992313209==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7116668969992313209==--

