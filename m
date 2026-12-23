Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C869E606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F5H3i/y3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Yydkbuuv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j9z9RizG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P0ZdMv+3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7IQnWN9cybOk9wKDFiql5kxri+r2NPcAuD82cGwDJVM=; b=F5H3i/y3PIOK/Uvx48eWA24ccw
	ma7mR2ru2KVzyH2Mg0kFhlLbLHqy70wHE6axd8ITt6XzmW8RvuArFwj7ypDsA+Hr3majbj/ezH7E/
	6NAQDxLNwlUyjLCPxFoCTzdIxcwybGsbzWJuQ9m+QAeg93kZ3j8kBFOb2C4lOMz0LsCc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLHp-000000005bW-2800;
	Wed, 23 Dec 2026 12:17:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgLHn-000000005bI-3icV
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:17:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BkepGMKrhQjBaHI1p2zV/XqysvFLQnGEI05pBgqsIOY=; b=YydkbuuvIVMn6miY36tah08reZ
 DpX7/xTWjNQYKtOMwOi7CgJNZqLozrMwK/Avorvu1U2KG/zaXsSv2dGhYzsvoRaIw8ZkV/J9euHxJ
 zraKAfj/rSCU1yVsO8u36TLd2H/7QsGRZpQeib4pTb2zeEfkC5MgIZRo+h3kGr5GhWC0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BkepGMKrhQjBaHI1p2zV/XqysvFLQnGEI05pBgqsIOY=; b=j9z9RizGWl+QBDfvIDyf89e421
 rrdk0vkQzlzol/A7HIRrA3CPX5prJRBm77gEij+ZAck0JNzAkV3G4zryJWw2grwtjNow43PNMfuJz
 MiBediKr7A+K1Oz2rRhcVwmx4NgBgO10kGZ9p8uu/051cAAjL7Mjgixfmf8jDZBH0t0M=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgLHj-0000000038w-0Qi6 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:17:39 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so16417715e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 04:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798028248; x=1798633048; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BkepGMKrhQjBaHI1p2zV/XqysvFLQnGEI05pBgqsIOY=;
 b=P0ZdMv+32HTscTG8vnVd8ZWEBv4U7RdmiE4oLL4Bt/LcxfI+fuBp9Eq5FNaqewgChn
 NY4x2J8TuDAIH1pNAEOL13mIwNCtDdyDaRUYUqSv8ZTZ88329Mn+iouf5NME9cC9o2lK
 OFbZLlfa1Hhkgr3WbQOKDv5iGQaLxnOQsYVImo8VJdro2ODBLcWb23koHVmkrQ36Ofea
 /ut1J8BfHnwhxWF8WT6HpIdQtBciCI/AY9Lu0rQGazZNFRSb2ADhr0NPsWDcThQm1RMX
 +1LlSX8rpMdBNWGZ6TXjw0UO6ssZWCz2w693J1AjVWHuspnwhNFTx6NcdGliv+WCN/ny
 hWpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798028248; x=1798633048;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BkepGMKrhQjBaHI1p2zV/XqysvFLQnGEI05pBgqsIOY=;
 b=EL5/3ymyBENCtzvRaq+bMSLsMmYetqYQpoILqfbrj7dFtyISEA/k3s+4cya/97rpV/
 LADYGpRoJncwJwq5wqd2Ig7HPuOKhTjK/dmwjnX3PA7h1KvkN5fY21+Ks7IufsxKUtVb
 Uc8/H5CZB+SxA8f6gyHG9zWvAM//TJWfEZ6HNRFjiIsYE2e5auncR65FLy8NyREITjU4
 QfS4uCqDBzwkhTy+d+bHcKTaGQPMzX3Gfe+hXCRMxskPQnIxuekUhFh6vkQIKIPwp5j/
 yGPl3vKl3UQh8Mh/5dOVAgAAwoRJ+ZDi4iOP0oJrlnwP5vmapsg6k9KB/IY8vnrbqVyc
 n7+A==
X-Forwarded-Encrypted: i=1;
 AL+hErGzECIwAiFnr0nr+VtuSYZ0AxdoDDl3sfVwcRsNpO5TBB+w+Mbbe/AT0ZXE8Y8PtBwdfVAFpt7rugCTqCCS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEUVyjdAB2gTGFPA5uyI0bcKqQB8GzPOk0Xw6h+Bc4C0OQjuWVx
 Esl5UyYmpNb1Bd3A5iQId/QcGqpPjL8yznQOZtpOiGq6QmV/7F6zEAA7fdTBdqGJEY3/tEWM+mb
 z+8q6w8Pc/+KmbFzubhGEGZVKJbjdi0R0g3IuxairDCPfOtGFJDG8axlBAgkBi7EIfC/ddpIi94
 ZW+Yd1dw==
X-Gm-Gg: AZFdTZfoRdVe6DXC7fQsVCtwcwfTVvmDs/yaxlszQ6BzR6sF7/6XDzpksEEbK+98qQB
 BXB6f4EOdxxnp5w+DLcwmWZA8cuRrjXL4cIsHhnqMAyxsONtKK/uC/FyfTsqPqN8AB+DAEu4DFO
 oImencdh9KnLqcila3hBM4TldJcQxBmmRicSXBraWYvL/ZteWWqOeHpls+jj2BHBuZVbn5u3lcL
 s7hFGUBbAPH/tzfC7XPIl3Gxpd8Fc/ML4GAWnHHt9+L9tDfjmrotSvd7W7oL7n73MVdoh+BBmcW
 2uJxnFNT0iyUmslA/KlQXurRYgwdLjpRZyMyTzp0WlXamZiQBYowXM7DvExtv/mLX8BpFsYzt1t
 QyaUY0KOtBRXx77LxGh43Z9qX+GJTivRgjJIBWjVPZAcdbMQe5A/B69vuVmMoUGVqWCixq7GXDx
 tKfFcYVNve31Jl1aPdxZxEYk43DJWzZMgJeoTsEEHT7lNVFUDGptfgsHyEgxP7l0L2TJux+DkBl
 pJM8TVpKZ5gd0J/MaF+XzqqFvPZr+1PDXBP4c+8ulR3tPz+YEZNhSCZ0pXyPNZQW6i8OTezkVRU
 Ak4qLDBD8iKFyvCudogoPvxZB/ulePfSDQbRZ5murRZqA8zW98XZ7Yz9H9J2apYDiOLkwFvLuCw
 /qgGMYIeBSvNZcJx56xt2gD6NwyPAU/tkVXWvz9voOociOirApITsfiPNmwps0UMRTcZN9+QZvH
 NHIG7LWwvWh1Y1LqEkktPyWNGMPEPzGEhCvBpljPs=
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id
 5b1f17b1804b1-4bdcf89aebfmr68631915e9.14.1798028248288; 
 Wed, 23 Dec 2026 04:17:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46fbcbdsm169511815e9.4.2026.12.23.04.17.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:17:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 12:17:27 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
X-Gerrit-Change-Number: 2453
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2453?usp=email>
X-Gerrit-Commit: 7bb996088757cecdece9cc70b74782db89562af5
In-Reply-To: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
References: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MjcxMDAwLkljOWQwYzIzY2RjNGE3YzM5ODZhMTU5YmViNTg0ZDY1OTZkNGIyNmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d0ebeb4eca2809bc9242748540dcd8ebd2b160fa-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgLHj-0000000038w-0Qi6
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 yura.uddr@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4799859539030263912=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4799859539030263912==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gM1UNKL+vHs="; charset=UTF-8

--gM1UNKL+vHs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2453?usp=3Demail )

Change subject: gerrit-submit-from-mail=2Es=
h: Ensure that Change-Id is generated
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

gerrit-submit-from-mail=2Esh: Ensure that Change-=
Id is generated

Nicer to have it present directly=2E
Also make the code sl=
ightly cleaner=2E

Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
Sig=
ned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Yuriy Dar=
nobyt <yura=2Euddr@gmail=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2453
Message-Id: <20261223115943=2E2906-1-gert@greenie=2Emuc=2E=
de>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261223115943=2E2906-1-=
gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
---
M dev-tools/gerrit-submit-from-mail=2Esh
1 file changed, 16 insertio=
ns(+), 7 deletions(-)




diff --git a/dev-tools/gerrit-submit-from-mail=2E=
sh b/dev-tools/gerrit-submit-from-mail=2Esh
index ad5775f=2E=2E058983c 1007=
55
--- a/dev-tools/gerrit-submit-from-mail=2Esh
+++ b/dev-tools/gerrit-subm=
it-from-mail=2Esh
@@ -5,6 +5,8 @@
 #    pushed to gerrit=2E Create it with
=
 #    git remote add gerrit ssh://<yourgerritusername>@gerrit=2Eopenvpn=2En=
et:29418/openvpn=2Egit
 # - the master branch does not contain pending comm=
its, move them to branches
+# - the Gerrit commit-msg hook is installed, so=
 that commits get Change-Id on --amend
+#   automatically=2E
 #
 # Usage:
 =
# - Pipe mail to this script on stdin
@@ -15,20 +17,27 @@
 
 TARGET_BRANCH=
=3D${1:-master}
 SOURCE_DIR=3D$(dirname $(readlink -e "${BASH_SOURCE[0]}"))=

+GIT=3D"git -C $(git -C $SOURCE_DIR rev-parse --show-toplevel)"
 TIMESTAMP=
=3D$(date +%Y%m%dT%H%M%S)
 
-git -C $SOURCE_DIR checkout $TARGET_BRANCH
-gi=
t -C $SOURCE_DIR checkout -B mail-submit-${TIMESTAMP}
-git -C $SOURCE_DIR a=
m
+$GIT checkout $TARGET_BRANCH
+$GIT checkout -B mail-submit-${TIMESTAMP}
=
+$GIT am
+
+# Gerrit needs a Change-Id trailer
+if ! $GIT log -n1 --format=
=3D%B | grep -qE '^Change-Id: I[0-9a-f]{40}$'; then
+    echo NOTE: Change-=
Id missing=2E Amending the commit to create one=2E
+    $GIT commit --amend=
 --no-edit
+fi
 
 warnings=3D0
-if git -C $SOURCE_DIR log -n1 --format=3D%a=
n | grep -q "via Openvpn-devel"; then
+if $GIT log -n1 --format=3D%an | gre=
p -q "via Openvpn-devel"; then
     echo WARNING: Author contains \"via Ope=
nvpn-devel\"
     echo Try to get an actual email-adress from the submitter=
!
     warnings=3D$((warnings + 1))
 fi
 
-if ! git -C $SOURCE_DIR log -n1 =
--format=3D%b | grep -qi "signed-off-by:"; then
+if ! $GIT log -n1 --format=
=3D%b | grep -qi "signed-off-by:"; then
     echo WARNING: Signed-off-by: l=
ine missing
     echo Consider adding it=2E
     warnings=3D$((warnings + 1=
))
@@ -36,7 +45,7 @@
 
 if [ "$warnings" -gt 0 ]; then
     echo Please fix=
 the $warnings warnings above before pushing=2E
-    echo Push the changes =
with git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH
+    echo =
Push the changes with $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 else
-=
    echo git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH
+    e=
cho $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 fi

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb=

Gerrit-Change-Number: 2453
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Reviewer: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--gM1UNKL+vHs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2453?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">gerrit-submit-from-mail=2Esh: Ensu=
re that Change-Id is generated<br><br>Nicer to have it present directly=2E<=
br>Also make the code slightly cleaner=2E<br><br>Change-Id: Ic9d0c23cdc4a7c=
3986a159beb584d6596d4b26fb<br>Signed-off-by: Frank Lichtenheld &lt;frank@li=
chtenheld=2Ecom&gt;<br>Acked-by: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453<br>Mess=
age-Id: &lt;20261223115943=2E2906-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: htt=
ps://lore=2Ekernel=2Eorg/openvpn-devel/20261223115943=2E2906-1-gert@greenie=
=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M dev-tools/gerrit-submit-from-mail=2Esh<br>1 file changed, 16 in=
sertions(+), 7 deletions(-)<br><br></pre>
<pre style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;"><span>diff --git a/dev-tools/gerrit-=
submit-from-mail=2Esh b/dev-tools/gerrit-submit-from-mail=2Esh</span><br><s=
pan>index ad5775f=2E=2E058983c 100755</span><br><span>--- a/dev-tools/gerri=
t-submit-from-mail=2Esh</span><br><span>+++ b/dev-tools/gerrit-submit-from-=
mail=2Esh</span><br><span>@@ -5,6 +5,8 @@</span><br><span> #    pushed to g=
errit=2E Create it with</span><br><span> #    git remote add gerrit ssh://&=
lt;yourgerritusername&gt;@gerrit=2Eopenvpn=2Enet:29418/openvpn=2Egit</span>=
<br><span> # - the master branch does not contain pending commits, move the=
m to branches</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# - th=
e Gerrit commit-msg hook is installed, so that commits get Change-Id on --a=
mend</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#   automatical=
ly=2E</span><br><span> #</span><br><span> # Usage:</span><br><span> # - Pip=
e mail to this script on stdin</span><br><span>@@ -15,20 +17,27 @@</span><b=
r><span> </span><br><span> TARGET_BRANCH=3D${1:-master}</span><br><span> SO=
URCE_DIR=3D$(dirname $(readlink -e &quot;${BASH_SOURCE[0]}&quot;))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+GIT=3D&quot;git -C $(git -C =
$SOURCE_DIR rev-parse --show-toplevel)&quot;</span><br><span> TIMESTAMP=3D$=
(date +%Y%m%dT%H%M%S)</span><br><span> </span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-git -C $SOURCE_DIR checkout $TARGET_BRANCH</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-git -C $SOURCE_DIR checkout -B mail-=
submit-${TIMESTAMP}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-gi=
t -C $SOURCE_DIR am</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
$GIT checkout $TARGET_BRANCH</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+$GIT checkout -B mail-submit-${TIMESTAMP}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+$GIT am</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# Gerrit needs a Change-Id trailer</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+if ! $GIT log -n1 --format=3D%B | grep -qE &#39;^Change-Id: =
I[0-9a-f]{40}$&#39;; then</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    echo NOTE: Change-Id missing=2E Amending the commit to create one=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    $GIT commit =
--amend --no-edit</span><br><span style=3D"color: hsl(120, 100%, 40%);">+fi=
</span><br><span> </span><br><span> warnings=3D0</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-if git -C $SOURCE_DIR log -n1 --format=3D%an | g=
rep -q &quot;via Openvpn-devel&quot;; then</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+if $GIT log -n1 --format=3D%an | grep -q &quot;via O=
penvpn-devel&quot;; then</span><br><span>     echo WARNING: Author contains=
 \&quot;via Openvpn-devel\&quot;</span><br><span>     echo Try to get an ac=
tual email-adress from the submitter!</span><br><span>     warnings=3D$((wa=
rnings + 1))</span><br><span> fi</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-if ! git -C $SOURCE_DIR log -n1 --format=3D%b =
| grep -qi &quot;signed-off-by:&quot;; then</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+if ! $GIT log -n1 --format=3D%b | grep -qi &quot;si=
gned-off-by:&quot;; then</span><br><span>     echo WARNING: Signed-off-by: =
line missing</span><br><span>     echo Consider adding it=2E</span><br><spa=
n>     warnings=3D$((warnings + 1))</span><br><span>@@ -36,7 +45,7 @@</span=
><br><span> </span><br><span> if [ &quot;$warnings&quot; -gt 0 ]; then</spa=
n><br><span>     echo Please fix the $warnings warnings above before pushin=
g=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    echo Push the=
 changes with git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    echo Push the cha=
nges with $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH</span><br><span> el=
se</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    echo git -C $SO=
URCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    echo $GIT push gerrit HEAD:refs/for/$TARG=
ET_BRANCH</span><br><span> fi</span><br></pre><p>To view, visit <a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail">change 2453</a=
>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div i=
temscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemp=
rop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic9d0=
c23cdc4a7c3986a159beb584d6596d4b26fb </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 2453 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;op=
envpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--gM1UNKL+vHs=--


--===============4799859539030263912==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4799859539030263912==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4799859539030263912==--

