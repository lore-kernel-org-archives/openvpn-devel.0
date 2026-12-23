Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA1B606A336
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lvJGeBTk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X4bqBwWC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mmIkJ78B;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GNfaCrst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T1d8McMz2RWjD8J6bq+rnJ+Y5a+iifbcdGRV+f/fSBw=; b=lvJGeBTkjwnCWNelyuy5TAZ3HU
	M1gISc/ziMQRODTadw0fSrCyRT9nrwIfBJvcU7PWf0sO7RbIEGY/YooFTZ5dYq6PesvQrQOBK/U0e
	m/Z+DzPIrgqz96UzGTsYckADe8ak0OmUR1mRtpI2foFTAE8vA3wK64NHBcMB3jswz978=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLHr-000000008Th-31xM;
	Wed, 23 Dec 2026 12:17:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgLHq-000000008TZ-0H20
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:17:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9DN1wuWFMxjXui9kXDub0DrGhzsiCegpNwSrhnB3mCc=; b=X4bqBwWCabKs+3NQcWgKTyFdGi
 YZ2z2AzH5Mk/zZh2Ft6Skn3gACYG8dW7m2kCQTCcg7qvaASXNCVYEt//Uljm1rSew6A/+L+mxEsPG
 bq0vyzxm1aGlBNzwJsWMP8O1+qsLN/gBoeusfMvzCipwWLRNbjDDKU4YUM7VTAPTB8kM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9DN1wuWFMxjXui9kXDub0DrGhzsiCegpNwSrhnB3mCc=; b=mmIkJ78BTaoj3aah9Wal6BJodf
 pFMIBesQm3kxu/HgrnPdH+QLXNC4ZECyKBDq9sQ2H6dJ5x8vyrjY/b/hnm/7yB8PLd82h3k/s6Hrz
 OuZbrQsJdRE9+lAL2R26KxjjVbbIEYL33hsxdf1nmvYzrvtn5F0ITM7L079fw6vcN0gc=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgLHi-000000005Wp-0ijl for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:17:41 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1098431f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 04:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798028247; x=1798633047; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9DN1wuWFMxjXui9kXDub0DrGhzsiCegpNwSrhnB3mCc=;
 b=GNfaCrstNzPsTt7rQ0UAeklQ89gXSg+6MnYUYzyR2Ou3ESrDi0qVjvQB4mOzdHf1mM
 5/kkeyL1VqEwfnKD+1wdQP/T/Y+LL3V0Ma5mdn45f7vS8PJAK1MAy/DwXth8lQBkWLdT
 bICAbKyzI52WL7z0G7HR7IR7G/G/RADWHfYLiJjMbTQ8gJ283qK/0dd+598BtwGuuzkD
 2XYqa6WhW1ftN+WG9fygaNwAt0RFmxICTMFslEw8i8zceUz4mfj6DBw7MXAv+A94T1oJ
 bmW0XkPKwAwQgWv1I1TcQrM4o9tx4LOD1mKj3CI9PlXKfAhkugIWAvD2G8Kt1diO1Jyx
 1PUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798028247; x=1798633047;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9DN1wuWFMxjXui9kXDub0DrGhzsiCegpNwSrhnB3mCc=;
 b=P2FObyWPjg7ygEUV0/vuHX2pBjBjdIZyVegwKTBPd8o7VvxKBt3QMbNX9zoURev2Rx
 qTqaEvMX3ed/n0AnDxIcgfGRXkHACBmaw0gsN9oFlDo0azlVdBwjDn2wAcIuah8yycGV
 J2pRTiPzJY8EgiNrawIQoFaBtuiHm3Pq9gXXyam9Kqieviw5AOiOMOed/vXNFToIg92S
 m7Xt6jBV7kiaC8upZ8UPmYyTCP+A/ADVkn8QrVRZ2ON8Xx8MbVdM5lipnfrrCTHLoAf0
 cVu3potICarjTEoT+jOyPt+1O89d8nRgWhj0SekYeAYzhSeo8Vgnwb6o05uZBDfSS9Z5
 IXzQ==
X-Gm-Message-State: AB4q+uFcU9UnjR+vSxCnFQYPslBZSt0DeeUSHrFeDt/CJseKUZAq4wGE
 RY7BbQ/62i/QCJldk87p+bQyEr+n5kN+F8Z0geAt+tKiDLXBOGsLwED5LRw+5CRE2stRGTfMf3s
 7Eu1urMEXhO8b1lNXIcRi/EIABDqNH08pdT1Gbk9w3vjXQQbhveSWUANup1Tj2mgt4LI7
X-Gm-Gg: AZFdTZeUZlM9nDkO+DFRT5aru86r3YJaIaPrVr8sYP72juinOtag0Qbcc+k3+fwGdpX
 +51qjjFnTGd9vtiey0ErrsffDIccZMZ54okXvVJ/YU77HRK8DHH4eih1oNAp/egpBSkgpZm/8ph
 BAV0bzp1yPgcBFmlgslliRdROMHAsoesNSsVDLuLGyb1LVmntpUiE/o7fZ7iIlcfHVwkACVDU9e
 ZeIhU7UNp6i0gVwSCm3jUwMPxyv8WlqXXbxwFOFx0GeCkK788WaVSCGLpi3TeXHYsSJ49kv/zE2
 ja3uBZZyTWqN552l8JrtVjGDiKPL6jaJ5iA2Fp59Fevz3HR+bzwvTjcUu8ScTcLUhvaLVjObPFg
 ccWGns72/4xD5P4ZvWnHfC2DblCQxQ9c2azU13ciJUZSjbALb9Uo1KK2XlH4HTjC+Oa7LAdpHHs
 qzABNvJlGjv/91JwsYqeX40Y8cRnZTjrOX07ZsF+SwiIBuWchCHR3a1vgrfj37ePPOK7hadQYaa
 FwtmLetb1GG7o4bzEky/6Nbpx8fSquSGZ4sc6Wpvbf7CIlNfBx+UcNvo4DSYpi2MipFxXEzAaxn
 T6hDSdxToEcLp4XBpvz284qdp1HEEq6AOmhrF9E3EToTTvzeoAMB25tj55pUkU9VjB3xFwN9qWy
 y6KP2GxghWRoZpFTcNGjpC5ePUj7x6dN/2/nMIbien8GKZQkaN/+dGMcBKYHLruQt856fXteLTR
 OaJOmpdvDedeDr72K0kWSpyeU/0dRGC4Kd52Cg/g==
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id
 ffacd0b85a97d-4effbcc8640mr9060700f8f.25.1798028247408; 
 Wed, 23 Dec 2026 04:17:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm4049832f8f.11.2026.12.23.04.17.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:17:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 12:17:26 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
X-Gerrit-Change-Number: 2453
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2453?usp=email>
X-Gerrit-Commit: 7bb996088757cecdece9cc70b74782db89562af5
In-Reply-To: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
References: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MjcxMDAwLkljOWQwYzIzY2RjNGE3YzM5ODZhMTU5YmViNTg0ZDY1OTZkNGIyNmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d0ebeb4eca2809bc9242748540dcd8ebd2b160fa-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgLHi-000000005Wp-0ijl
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2142363760507851848=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2142363760507851848==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CLqQfG0KD40="; charset=UTF-8

--CLqQfG0KD40=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
453?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by Yuriy Darnobyt


Change subject: gerrit-submit-from-mail=2E=
sh: Ensure that Change-Id is generated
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


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/53/2453/2

diff --git a/dev-tools/gerrit-submit-from-mail=
=2Esh b/dev-tools/gerrit-submit-from-mail=2Esh
index ad5775f=2E=2E058983c 1=
00755
--- a/dev-tools/gerrit-submit-from-mail=2Esh
+++ b/dev-tools/gerrit-s=
ubmit-from-mail=2Esh
@@ -5,6 +5,8 @@
 #    pushed to gerrit=2E Create it wi=
th
 #    git remote add gerrit ssh://<yourgerritusername>@gerrit=2Eopenvpn=
=2Enet:29418/openvpn=2Egit
 # - the master branch does not contain pending =
commits, move them to branches
+# - the Gerrit commit-msg hook is installed=
, so that commits get Change-Id on --amend
+#   automatically=2E
 #
 # Usag=
e:
 # - Pipe mail to this script on stdin
@@ -15,20 +17,27 @@
 
 TARGET_BRA=
NCH=3D${1:-master}
 SOURCE_DIR=3D$(dirname $(readlink -e "${BASH_SOURCE[0]}=
"))
+GIT=3D"git -C $(git -C $SOURCE_DIR rev-parse --show-toplevel)"
 TIMEST=
AMP=3D$(date +%Y%m%dT%H%M%S)
 
-git -C $SOURCE_DIR checkout $TARGET_BRANCH
=
-git -C $SOURCE_DIR checkout -B mail-submit-${TIMESTAMP}
-git -C $SOURCE_DI=
R am
+$GIT checkout $TARGET_BRANCH
+$GIT checkout -B mail-submit-${TIMESTAM=
P}
+$GIT am
+
+# Gerrit needs a Change-Id trailer
+if ! $GIT log -n1 --form=
at=3D%B | grep -qE '^Change-Id: I[0-9a-f]{40}$'; then
+    echo NOTE: Chang=
e-Id missing=2E Amending the commit to create one=2E
+    $GIT commit --ame=
nd --no-edit
+fi
 
 warnings=3D0
-if git -C $SOURCE_DIR log -n1 --format=3D=
%an | grep -q "via Openvpn-devel"; then
+if $GIT log -n1 --format=3D%an | g=
rep -q "via Openvpn-devel"; then
     echo WARNING: Author contains \"via O=
penvpn-devel\"
     echo Try to get an actual email-adress from the submitt=
er!
     warnings=3D$((warnings + 1))
 fi
 
-if ! git -C $SOURCE_DIR log -n=
1 --format=3D%b | grep -qi "signed-off-by:"; then
+if ! $GIT log -n1 --form=
at=3D%b | grep -qi "signed-off-by:"; then
     echo WARNING: Signed-off-by:=
 line missing
     echo Consider adding it=2E
     warnings=3D$((warnings +=
 1))
@@ -36,7 +45,7 @@
 
 if [ "$warnings" -gt 0 ]; then
     echo Please f=
ix the $warnings warnings above before pushing=2E
-    echo Push the change=
s with git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH
+    ech=
o Push the changes with $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 else=

-    echo git -C $SOURCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH
+   =
 echo $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH
 fi

-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596=
d4b26fb
Gerrit-Change-Number: 2453
Gerrit-PatchSet: 2
Gerrit-Owner: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Yuriy Darnobyt <yura=2Euddr@gmail=2Ec=
om>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--CLqQfG0KD40=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2453?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by Yuriy Darnobyt</p><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gerr=
it-submit-from-mail=2Esh: Ensure that Change-Id is generated<br><br>Nicer t=
o have it present directly=2E<br>Also make the code slightly cleaner=2E<br>=
<br>Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb<br>Signed-off-by: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Yuriy Darnob=
yt &lt;yura=2Euddr@gmail=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2453<br>Message-Id: &lt;20261223115943=2E2906-1-gert@gre=
enie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261=
223115943=2E2906-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &=
lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M dev-tools/gerrit-submit-from-mai=
l=2Esh<br>1 file changed, 16 insertions(+), 7 deletions(-)<br><br></pre><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/53/2453/2</pre><pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/dev-tools/gerrit-submit-from-mail=2Esh b/de=
v-tools/gerrit-submit-from-mail=2Esh</span><br><span>index ad5775f=2E=2E058=
983c 100755</span><br><span>--- a/dev-tools/gerrit-submit-from-mail=2Esh</s=
pan><br><span>+++ b/dev-tools/gerrit-submit-from-mail=2Esh</span><br><span>=
@@ -5,6 +5,8 @@</span><br><span> #    pushed to gerrit=2E Create it with</s=
pan><br><span> #    git remote add gerrit ssh://&lt;yourgerritusername&gt;@=
gerrit=2Eopenvpn=2Enet:29418/openvpn=2Egit</span><br><span> # - the master =
branch does not contain pending commits, move them to branches</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+# - the Gerrit commit-msg hook i=
s installed, so that commits get Change-Id on --amend</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#   automatically=2E</span><br><span> #</=
span><br><span> # Usage:</span><br><span> # - Pipe mail to this script on s=
tdin</span><br><span>@@ -15,20 +17,27 @@</span><br><span> </span><br><span>=
 TARGET_BRANCH=3D${1:-master}</span><br><span> SOURCE_DIR=3D$(dirname $(rea=
dlink -e &quot;${BASH_SOURCE[0]}&quot;))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+GIT=3D&quot;git -C $(git -C $SOURCE_DIR rev-parse --sh=
ow-toplevel)&quot;</span><br><span> TIMESTAMP=3D$(date +%Y%m%dT%H%M%S)</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-git -C $=
SOURCE_DIR checkout $TARGET_BRANCH</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-git -C $SOURCE_DIR checkout -B mail-submit-${TIMESTAMP}</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-git -C $SOURCE_DIR am</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+$GIT checkout $TARGET_BRAN=
CH</span><br><span style=3D"color: hsl(120, 100%, 40%);">+$GIT checkout -B =
mail-submit-${TIMESTAMP}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+$GIT am</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+# Gerrit needs a Change-Id=
 trailer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if ! $GIT l=
og -n1 --format=3D%B | grep -qE &#39;^Change-Id: I[0-9a-f]{40}$&#39;; then<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    echo NOTE: Chang=
e-Id missing=2E Amending the commit to create one=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    $GIT commit --amend --no-edit</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+fi</span><br><span> </span>=
<br><span> warnings=3D0</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-if git -C $SOURCE_DIR log -n1 --format=3D%an | grep -q &quot;via Openvpn-=
devel&quot;; then</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if=
 $GIT log -n1 --format=3D%an | grep -q &quot;via Openvpn-devel&quot;; then<=
/span><br><span>     echo WARNING: Author contains \&quot;via Openvpn-devel=
\&quot;</span><br><span>     echo Try to get an actual email-adress from th=
e submitter!</span><br><span>     warnings=3D$((warnings + 1))</span><br><s=
pan> fi</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-if ! git -C $SOURCE_DIR log -n1 --format=3D%b | grep -qi &quot;signed-o=
ff-by:&quot;; then</span><br><span style=3D"color: hsl(120, 100%, 40%);">+i=
f ! $GIT log -n1 --format=3D%b | grep -qi &quot;signed-off-by:&quot;; then<=
/span><br><span>     echo WARNING: Signed-off-by: line missing</span><br><s=
pan>     echo Consider adding it=2E</span><br><span>     warnings=3D$((warn=
ings + 1))</span><br><span>@@ -36,7 +45,7 @@</span><br><span> </span><br><s=
pan> if [ &quot;$warnings&quot; -gt 0 ]; then</span><br><span>     echo Ple=
ase fix the $warnings warnings above before pushing=2E</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    echo Push the changes with git -C $SOU=
RCE_DIR push gerrit HEAD:refs/for/$TARGET_BRANCH</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    echo Push the changes with $GIT push gerri=
t HEAD:refs/for/$TARGET_BRANCH</span><br><span> else</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    echo git -C $SOURCE_DIR push gerrit HEA=
D:refs/for/$TARGET_BRANCH</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    echo $GIT push gerrit HEAD:refs/for/$TARGET_BRANCH</span><br><spa=
n> fi</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2453?usp=3Demail">change 2453</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159be=
b584d6596d4b26fb </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2453 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>

</body></html>
--CLqQfG0KD40=--


--===============2142363760507851848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2142363760507851848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2142363760507851848==--

