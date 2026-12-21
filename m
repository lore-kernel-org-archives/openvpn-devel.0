Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D092606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kqUnNf6K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ART19G9c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YFGE5g9c;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Vu/dzpGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=5bc6ZhY3P+/kuzSKaMIZ+g/6dBpotI6k29Otwubo1mM=; b=kqUnNf6KkBgyB3zPPg1aa0SLSc
	kiV5Qs3Jpr7qTBSXneid7mQQI1TyRMikUVjZ3iLS81bPVrlQ3EN/wcoXUw9nazJHNhb1yFq3vBabV
	GKg/31octMCPCZRWbCqhqyAWZ7+jeBVf7LmUkrwEsgN18Ok47CCO9mDjST8blF1F9Gb0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcHu-000000003bq-1pp0;
	Mon, 21 Dec 2026 12:14:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfcHq-000000003bh-17Cj
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:14:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lM59ne/RdpXdsOaLJFR3dUHUYWjog8YC505r+JrA8XE=; b=ART19G9cELBNO7pFaOndIN6flk
 LT+w2VStqwItuJI5ItWnhvf9AV8IdAft1NJpocfZyroQRvBm2wh+oz+Xj44un/lEm+QXNSLWeNwTO
 U1PmUv0TvqTbgoAx2qtDiNTDQI1SNcXrb61cWt44wSvoCPZBay9ZSa8CoSJEqWuaNc44=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lM59ne/RdpXdsOaLJFR3dUHUYWjog8YC505r+JrA8XE=; b=YFGE5g9cUzdqzSpYckRf3h1la7
 ae8cQOQcjL4jiGdwZUZdKISO8rEPMD8/navLRIwdc7A5Le5vp5tztDPHqkh7hyQX0PE2PqGZ+h2Oq
 2UOMeQudL99qN6+29pT4MuLqj8Rn3FKShTFgmOma+RLaJVNWvdxxsK/TbNLuxLxOr3SY=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfcHo-000000000MY-1mrL for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:14:42 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso637530f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797855274; x=1798460074; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lM59ne/RdpXdsOaLJFR3dUHUYWjog8YC505r+JrA8XE=;
 b=Vu/dzpGcgnIDEkl4PIBUiqj2mS0fsfHvU/t1iXA5TLJuI4gc5MUZ3h+C0BCTMUD/jJ
 qoMOpMHv3IALBLjyfouumUxJovmswsE23Kg2E4nDiC5oYja5hxuXHpatmeFFMwnd6+X4
 tJ+w0rpzvvQaQ1BjZkcCgtq56qQBtpxqCugamdxmwZBFxAv5/MAg7wkfO9qCNyfPiK8M
 8gJqPb9BE/7AEnEuDf/BOA36hPixDpOUqcbOFXEJaXOdAVJhbKfOC4uKHTn5CAcElSWm
 bJhYFOGaDk1s3Viv3rMtNWzjf9+S0RSBmgVYCkLaZrBKC3hYzPs9YURPaHARu6NXJODE
 F9vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797855274; x=1798460074;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lM59ne/RdpXdsOaLJFR3dUHUYWjog8YC505r+JrA8XE=;
 b=BglZQJkg9xeakjYsb9642lL8iD/G52r9DskU5QoaBGpug2P3xOzo1d+io0FcTPIG4O
 1eNe1OIJ/3TmZrqLg02WBvzk1gZ73Vk/hTHFaz81CysiCZkLVH6GgMyqxHMmEZF9reJN
 OUIM6SX9ObB4IsB7ZKRy1NwD2RpOqInA0d2Z5S3WBgmbMifLsT4+poIeNWtjUPBxpCiv
 K0Ab2fKcZMdXIlqkOpnmNuQAUJZmmMWo9thOhlfs9ldaaOnb/kguvit/qC4BUWa504uZ
 RAkwEdu2LfkI4wQNNI9iSLV/r1/f6AXAmXCODl3cE1+Su8xVUCAHxxm0PFUeu403lunq
 steQ==
X-Gm-Message-State: AB4q+uF4uLprilxv1f4aj6tJMaFWuzp1iTyM+QU22i77EtwlPzHN98yk
 3yA1rLBbJYZ5mYTPHWmh9JFfx2immng0VpCVUw9CreHu9S+6HsrNHY4fcistviwpkosBCir531K
 JrPYBxX9xtYjGzXZlRydtbsCXl2NWOHN1G5q00Pgq1ehhvh4r4ERDypVu+2Ek/yPBHisG/4QWC0
 OemzHwAg==
X-Gm-Gg: AZFdTZd1vMxanlD1v8jAIyf4Mp2xsxLquw6VMs6DOw/Mb1IXLNmQXFTMjxGJAGtHbOt
 qbQ1M4JbgZXoOMwIx+BEKAExLefW8wU7iy+k8nq6w/NmfCtYwO4iNeIcpZCZtI++SwfIKg7PDzJ
 JmKAopHCxlBiTlPBje2Fy6Lgk1WAhyOzsQrIeQdL3AGKmeIL/nCbHPmxbubodth+W0hfN7N6Ar2
 oymFMS4t+d/riPh7+MoBiWl/1+BmVT2F2t3x1iu7kl2e2np97KERZ2QGQBlM12bULI8bq0x/R5m
 36XhQWafpBO47qvX4IUeI1Ldds0h1rXhNTb+kb36ePtpNV42GGVBleQHLRp0DL892vUetfsHwou
 DFz4ZCq22mK74wJMKgyhKZwXf0NYyI6m0DpA3ee8lAvTIwpymKQwWfgxqGfEUd8v6w6X+oOCfWU
 s2cQQVtPhL42yTgDOWhNI2qvsL5garzRlrjh5tMFx5DVk6XPOgrV2x8wu1Oe6eOV5OnOcB7bPBl
 PpHdbUIw/uuQxb+LMTYeBbHTQXUIc3YvtdCQYdTKYg2SU5J7u1sKimi/c4LcJMcfW4I19ZdzNQN
 n5Bms7Yw42CWRQp822cEmxW1l+kMmbE6fe/EbImfU7xoHSaWEsAxLMjSLeK6LeXMQAtcCvA5UQm
 KvgB/tS3AyhMSpFtHlwuL/KINB/LWXyfG2x9KKT3EhGmxYRv3Wmm/g5sn0MZXgNjEykY+ZubTrB
 /cMc2fi2l0WinLgDlyEBLyc4m0oahI52ILmT6Qsw==
X-Received: by 2002:a05:600c:8b74:b0:4bd:a21f:745b with SMTP id
 5b1f17b1804b1-4bdb2552c88mr120983475e9.15.1797855273507; 
 Mon, 21 Dec 2026 04:14:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm195786785e9.15.2026.12.21.04.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:14:33 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:14:32 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
X-Gerrit-Change-Number: 2453
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2453?usp=email>
X-Gerrit-Commit: 3503a5ecd47d7dfb30bd23bb8e709b6c4000dd4a
References: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MjcxMDAwLkljOWQwYzIzY2RjNGE3YzM5ODZhMTU5YmViNTg0ZDY1OTZkNGIyNmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a45b117b0c529e1887fd14e8406e537755a68469-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfcHo-000000000MY-1mrL
Subject: [Openvpn-devel] [S] Change in openvpn[master]:
 gerrit-submit-from-mail.sh: Ensure that Change-Id is generated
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
Content-Type: multipart/mixed; boundary="===============7864287705380153919=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7864287705380153919==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6nOwsaH3FCI="; charset=UTF-8

--6nOwsaH3FCI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2453?usp=3Demail

to review the following change=2E
=


Change subject: gerrit-submit-from-mail=2Esh: Ensure that Change-Id is ge=
nerated
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

gerr=
it-submit-from-mail=2Esh: Ensure that Change-Id is generated

Nicer to have=
 it present directly=2E
Also make the code slightly cleaner=2E

Change-Id: =
Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
Signed-off-by: Frank Lichtenheld =
<frank@lichtenheld=2Ecom>
---
M dev-tools/gerrit-submit-from-mail=2Esh
1 fi=
le changed, 16 insertions(+), 7 deletions(-)



  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/53/2453/1

diff --git a/dev-tools/g=
errit-submit-from-mail=2Esh b/dev-tools/gerrit-submit-from-mail=2Esh
index =
ad5775f=2E=2E058983c 100755
--- a/dev-tools/gerrit-submit-from-mail=2Esh
++=
+ b/dev-tools/gerrit-submit-from-mail=2Esh
@@ -5,6 +5,8 @@
 #    pushed to =
gerrit=2E Create it with
 #    git remote add gerrit ssh://<yourgerritusern=
ame>@gerrit=2Eopenvpn=2Enet:29418/openvpn=2Egit
 # - the master branch does=
 not contain pending commits, move them to branches
+# - the Gerrit commit-=
msg hook is installed, so that commits get Change-Id on --amend
+#   automa=
tically=2E
 #
 # Usage:
 # - Pipe mail to this script on stdin
@@ -15,20 +1=
7,27 @@
 
 TARGET_BRANCH=3D${1:-master}
 SOURCE_DIR=3D$(dirname $(readlink =
-e "${BASH_SOURCE[0]}"))
+GIT=3D"git -C $(git -C $SOURCE_DIR rev-parse --sh=
ow-toplevel)"
 TIMESTAMP=3D$(date +%Y%m%dT%H%M%S)
 
-git -C $SOURCE_DIR che=
ckout $TARGET_BRANCH
-git -C $SOURCE_DIR checkout -B mail-submit-${TIMESTAM=
P}
-git -C $SOURCE_DIR am
+$GIT checkout $TARGET_BRANCH
+$GIT checkout -B m=
ail-submit-${TIMESTAMP}
+$GIT am
+
+# Gerrit needs a Change-Id trailer
+if =
! $GIT log -n1 --format=3D%B | grep -qE '^Change-Id: I[0-9a-f]{40}$'; then
=
+    echo NOTE: Change-Id missing=2E Amending the commit to create one=2E
+=
    $GIT commit --amend --no-edit
+fi
 
 warnings=3D0
-if git -C $SOURCE_DI=
R log -n1 --format=3D%an | grep -q "via Openvpn-devel"; then
+if $GIT log -=
n1 --format=3D%an | grep -q "via Openvpn-devel"; then
     echo WARNING: Au=
thor contains \"via Openvpn-devel\"
     echo Try to get an actual email-ad=
ress from the submitter!
     warnings=3D$((warnings + 1))
 fi
 
-if ! git =
-C $SOURCE_DIR log -n1 --format=3D%b | grep -qi "signed-off-by:"; then
+if =
! $GIT log -n1 --format=3D%b | grep -qi "signed-off-by:"; then
     echo WA=
RNING: Signed-off-by: line missing
     echo Consider adding it=2E
     war=
nings=3D$((warnings + 1))
@@ -36,7 +45,7 @@
 
 if [ "$warnings" -gt 0 ]; th=
en
     echo Please fix the $warnings warnings above before pushing=2E
-   =
 echo Push the changes with git -C $SOURCE_DIR push gerrit HEAD:refs/for/$T=
ARGET_BRANCH
+    echo Push the changes with $GIT push gerrit HEAD:refs/for=
/$TARGET_BRANCH
 else
-    echo git -C $SOURCE_DIR push gerrit HEAD:refs/fo=
r/$TARGET_BRANCH
+    echo $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 f=
i

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic9d0c23cdc4a=
7c3986a159beb584d6596d4b26fb
Gerrit-Change-Number: 2453
Gerrit-PatchSet: 1
=
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--6nOwsaH3FCI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">gerrit-submit-from-mail=2Esh: Ensure that Change-Id is gen=
erated<br><br>Nicer to have it present directly=2E<br>Also make the code sl=
ightly cleaner=2E<br><br>Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26=
fb<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>-=
--<br>M dev-tools/gerrit-submit-from-mail=2Esh<br>1 file changed, 16 insert=
ions(+), 7 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/53/2453/1</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/dev=
-tools/gerrit-submit-from-mail=2Esh b/dev-tools/gerrit-submit-from-mail=2Es=
h</span><br><span>index ad5775f=2E=2E058983c 100755</span><br><span>--- a/d=
ev-tools/gerrit-submit-from-mail=2Esh</span><br><span>+++ b/dev-tools/gerri=
t-submit-from-mail=2Esh</span><br><span>@@ -5,6 +5,8 @@</span><br><span> # =
   pushed to gerrit=2E Create it with</span><br><span> #    git remote add =
gerrit ssh://&lt;yourgerritusername&gt;@gerrit=2Eopenvpn=2Enet:29418/openvp=
n=2Egit</span><br><span> # - the master branch does not contain pending com=
mits, move them to branches</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+# - the Gerrit commit-msg hook is installed, so that commits get Ch=
ange-Id on --amend</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
   automatically=2E</span><br><span> #</span><br><span> # Usage:</span><br>=
<span> # - Pipe mail to this script on stdin</span><br><span>@@ -15,20 +17,=
27 @@</span><br><span> </span><br><span> TARGET_BRANCH=3D${1:-master}</span=
><br><span> SOURCE_DIR=3D$(dirname $(readlink -e &quot;${BASH_SOURCE[0]}&qu=
ot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+GIT=3D&quot;gi=
t -C $(git -C $SOURCE_DIR rev-parse --show-toplevel)&quot;</span><br><span>=
 TIMESTAMP=3D$(date +%Y%m%dT%H%M%S)</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-git -C $SOURCE_DIR checkout $TARGET_BRANCH<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-git -C $SOURCE_DIR che=
ckout -B mail-submit-${TIMESTAMP}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-git -C $SOURCE_DIR am</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+$GIT checkout $TARGET_BRANCH</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+$GIT checkout -B mail-submit-${TIMESTAMP}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+$GIT am</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# Gerrit needs a Change-Id trailer</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+if ! $GIT log -n1 --format=3D%B | grep -qE &#=
39;^Change-Id: I[0-9a-f]{40}$&#39;; then</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    echo NOTE: Change-Id missing=2E Amending the commi=
t to create one=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   $GIT commit --amend --no-edit</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+fi</span><br><span> </span><br><span> warnings=3D0</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-if git -C $SOURCE_DIR log -n1 --f=
ormat=3D%an | grep -q &quot;via Openvpn-devel&quot;; then</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+if $GIT log -n1 --format=3D%an | grep=
 -q &quot;via Openvpn-devel&quot;; then</span><br><span>     echo WARNING: =
Author contains \&quot;via Openvpn-devel\&quot;</span><br><span>     echo T=
ry to get an actual email-adress from the submitter!</span><br><span>     w=
arnings=3D$((warnings + 1))</span><br><span> fi</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-if ! git -C $SOURCE_DIR log -n1=
 --format=3D%b | grep -qi &quot;signed-off-by:&quot;; then</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+if ! $GIT log -n1 --format=3D%b | gr=
ep -qi &quot;signed-off-by:&quot;; then</span><br><span>     echo WARNING: =
Signed-off-by: line missing</span><br><span>     echo Consider adding it=2E=
</span><br><span>     warnings=3D$((warnings + 1))</span><br><span>@@ -36,7=
 +45,7 @@</span><br><span> </span><br><span> if [ &quot;$warnings&quot; -gt=
 0 ]; then</span><br><span>     echo Please fix the $warnings warnings abov=
e before pushing=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  echo Push the changes with git -C $SOURCE_DIR push gerrit HEAD:refs/for/$=
TARGET_BRANCH</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ec=
ho Push the changes with $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH</spa=
n><br><span> else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
echo git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    echo $GIT push gerrit HEAD=
:refs/for/$TARGET_BRANCH</span><br><span> fi</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail"=
>change 2453</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
53?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2453 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></=
html>
--6nOwsaH3FCI=--


--===============7864287705380153919==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7864287705380153919==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7864287705380153919==--

