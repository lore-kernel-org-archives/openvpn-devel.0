Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE104606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KM3SyisI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KFAfO5ZZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LAJSsrs1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ABhQFy49
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=necyggAELufBTc5oFR/jMfVL2bCEodtZCiIFd4Jyw9U=; b=KM3SyisI9LtqVLXAua0f0ly+Gu
	VBFqnfPKZxkAB1dMHjva+4u5VEuAekoEL6UwaXXav7BVeeytrfTpbcletJ1gAeROAzhwIeilLrtIN
	ery6+h+7Hrsl6odgFDHE3jpia0w/JE/kgreYPr7xxaMDI9rZ2Qnw7+OiiTH3kNZ9BNF0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXkO7-000000000J2-0pY3;
	Sun, 29 Nov 2026 19:16:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXkO5-000000000Iu-2o8F
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:16:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eyn0iGbMa79vO03LrchgRD3dD2aNds9oZmVB+ny+OSw=; b=KFAfO5ZZYG3JudVfP/euSCOkcP
 5vIHR+gKVcgwkYwkXNNwhJ51dZhzOOFisfEywHeZ2/oIzRHXBhKL4uxCX4YRVb02zqAO2W8kQ3SFr
 31uLUCEVIc+JZI++WPl31Zg55Lf+OkHikIAh22vDzyJA/CVqvUfeu1neExs3vs71nL24=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eyn0iGbMa79vO03LrchgRD3dD2aNds9oZmVB+ny+OSw=; b=LAJSsrs1FT7czIiF96suX5+/Ou
 xiXrenWuHTrEKcme/mYYAau0vAMuhkvDbuhRZOa556wCiPk/1bRm8u7q6R7KCKxFfWG7rcU55sqfV
 Fm2JdCTNhRpFf3+uDPPtKEIPrET06ZKR2LQIdgAZXyLQ1PhUWcNnP3f8laHddGDyflMs=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXkO4-000000007Lk-0QI4 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:16:37 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb77a462c6so75925605e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 11:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795979789; x=1796584589; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eyn0iGbMa79vO03LrchgRD3dD2aNds9oZmVB+ny+OSw=;
 b=ABhQFy4956aQyvdui/jGPuLF+4Hh+IfBGv9Gm+ZCAZbtUlkH74bZHfAX8R0b5rjfD3
 c4SRi+pi3pfTT6H6ppNxG63TyukHcdNjbm2BOWknTqBiKDZeBHdNoscT7ZZ478GDs8ih
 4ANY2NnuGHCbmhV0doMf6ySRba2GThlJG9AYTfbGnagjo7HJ4lBMHsAd4lDQUxQU3OVg
 hK+hRujt0mFnq4WqK1SHJ059O3954u9VNpuf5tGcq/IjXHoKhcmgSLoLhfhXUyBK9nQ+
 boCy+1n6LlyovotDyw41CFG/gT1WU37UMyZoxyi7dDIYPNiI2WNYZDq0yR2GNdMDZh4z
 OiyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795979789; x=1796584589;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eyn0iGbMa79vO03LrchgRD3dD2aNds9oZmVB+ny+OSw=;
 b=AeQuI+pfYDELOcz4pVQlYjFkoyJJPqttK6eTpObUMBlyq8PO+GFPtZ9wjxulrJfLwS
 8vf17yxgpEKZy3vaUC0EXAP8GP2m4M1OibCC09jrnUxk1t8tINg7VKcSnOjfGDHyG590
 IGJXs6KVIPKPLEgsPUhl/FonccpU0zNkRZ5u7U3Mhvn0kK+7IXWBsRCydnlDPs0d7L8R
 bzVoWPM98iPGCVwfKCSoeAU2lxAsxBCFN4qqUTpxqtOj3unymu2Gm0ROdG2lJVghAhC4
 6lFPQVgoZEnZMDmcwgUj8bol6nazOnbv8VXm9A2FOYPomThJrrGCKp5LPkvNlgzH0J8U
 tTtw==
X-Gm-Message-State: APuU4Z/SziTAyzyTCOnPGS+Il98iyYh7pjJ9ssrpoTmH6w2yWOfPpr0V
 eG4rMOP3nkAOWq376y46KF0kPy3KCc9UbLJ1+Y3mOG+8Lf6yPBaEy5tCINEqJr8x0qq5LMcJpnx
 Y8fbiUDUD0vyXRSsNitLY+A5c8QCPMPS6DowqGbUDIct+GC6nsnacEKY6Cws9/O074sjgbUT1sd
 XUGBz6kA==
X-Gm-Gg: AZFdTZcgZil9hjeH13wE5eV2EQ1bulDF9P6XM6mzGH67RzFXoFvbtvm0HNwY1IYlId5
 QCJ+IP5eB3ItThvabBgzRG5xykAwJq2en9W9Qjgd/Zx2bETvAiSuMnUFCDjGKaAgJ1r8OVvuWRl
 An2vYWia88og4o7/bPRU3Q57zO/aQMt63oqh/aKE9EnQlrCskOBdHKC1Zfozir8ppfJT/7x/vk0
 vUUQ7t5QERkmYWmatkgtydwUDA4iigx8Dmauf+PTMhao4DCY2lTJpSWJ/U0ZEKmRaVmywJx2R2Q
 tFeUXa/r+xfq+ytfQpb19ftHmgA56yYmPFOXnvAMVDLlQYWrWmjpYEB1zVCXhXISZltc2ai2FvQ
 nMldTrR2evS7rz/OEv4M7hF/ZxMyf17YMsvD33FPyZgeptWNdFg2ObEcZqoRhD2EVb2XJYJHN6D
 P7feUMKUD7lVaWB8vQhVqgscynH2wPy9NMGO+QBklz76kRf0mi4BvFcfi793Im2JGmpTmQMMd+c
 a/MJDP6Vd8OLhsaqrkw7vLDat/6ZD9OAiaVB+x14Ph9PF9yQxcs4bdizLGA0sPdmowt+NfPkUE1
 sSEmHPHBl8f8Pt27MpTS5rN6X58QA7maqahnGdb4I43VoRd6eTiYS8XouI9JPaSvK0gIEjGVppx
 ujU6YQk1H5Xcnd6cR3flgH56nyYaxntGgIsRZeplbBowpRIeuHSI0w0mmBfsgWPpXeHLVpnrv6Y
 2ZTnNG00+p1M9fgNT8L2H+Iwl/QV4F2dScNNfW
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id
 5b1f17b1804b1-4bbba61a187mr124990675e9.7.1795979789257; 
 Sun, 29 Nov 2026 11:16:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb97e5356sm203665115e9.4.2026.11.29.11.16.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:16:28 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 19:16:28 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
X-Gerrit-Change-Number: 2372
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2372?usp=email>
X-Gerrit-Commit: fd487107e63b26013e6c5389a1de87e7e46a3e1d
References: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc5Nzg3MDAwLkllNjIyMjFlYjgyNTZhNjY5MWU0ZmNjYWVmMmUxZWIwZThmNDljODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <96a69c6944c12a7075f99211ae6b0c2eca836711-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXkO4-000000007Lk-0QI4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: t_client: don't
 abort the script on a stuck tentative state
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7895281626811367184=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7895281626811367184==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uFwdK9sPVKs="; charset=UTF-8

--uFwdK9sPVKs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2372?usp=3Demail

to review the following change=2E
=


Change subject: t_client: don't abort the script on a stuck tentative sta=
te
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

t_client: =
don't abort the script on a stuck tentative state

Fail only the affected t=
est run instead of exiting the script=2E Before
openvpn starts, skip the ru=
n and clean up=2E While it runs, record the
failure and carry on=2E After i=
t stops, run the pre/post comparison
without the tentative flags=2E

Github=
: closes OpenVPN/openvpn#1161
Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8=
f49c835
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M tests/=
t_client=2Esh=2Ein
1 file changed, 17 insertions(+), 11 deletions(-)



  g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2372/1

=
diff --git a/tests/t_client=2Esh=2Ein b/tests/t_client=2Esh=2Ein
index d81c=
ef0=2E=2E39c3a2f 100755
--- a/tests/t_client=2Esh=2Ein
+++ b/tests/t_client=
=2Esh=2Ein
@@ -265,7 +265,7 @@
 
 # ---------------------------------------=
-------------------
 # check ifconfig output on whether some address is in =
"tentative" state
-# repeats calling get_ifconfig_route until it does not
+=
# repeats calling get_ifconfig_route until it does not, fails after 30s
 # =
 arg1: log file
 check_tentative_state()
 {
@@ -414,8 +414,15 @@
     outpu=
t "save pre-openvpn ifconfig + route"
     get_ifconfig_route >$LOGDIR/$SUF=
:ifconfig_route_pre=2Etxt
     if ! check_tentative_state $LOGDIR/$SUF:ifco=
nfig_route_pre=2Etxt; then
+        output "skip rest of sub-tests for test=
 run $SUF=2E"
+        SUMMARY_FAIL=3D"$SUMMARY_FAIL $SUF"
+        exit_co=
de=3D30
         printf "$outbuf"
-        exit 1
+        if [ -n "$test_c=
leanup" ]; then
+            echo "cleaning up: '$test_cleanup'"
+         =
   eval $test_cleanup
+        fi
+        continue
     fi
 
     output "=
\nrun pre-openvpn ping tests - targets must not be reachable=2E=2E=2E"
@@ -=
523,10 +530,7 @@
     # compare whether anything changed in ifconfig/route =
setup?
     output "save ifconfig+route"
     get_ifconfig_route >$LOGDIR/$=
SUF:ifconfig_route=2Etxt
-    if ! check_tentative_state $LOGDIR/$SUF:ifcon=
fig_route=2Etxt; then
-        printf "$outbuf"
-        exit 1
-    fi
+  =
  check_tentative_state $LOGDIR/$SUF:ifconfig_route=2Etxt
 
     if [ "$exp=
ect_ifconfig4" =3D "-" ]; then
         output "skip ifconfig+route check"
=
@@ -563,15 +567,17 @@
     fi
 
     output "\nsave post-openvpn ifconfig +=
 route=2E=2E=2E"
-    get_ifconfig_route >$LOGDIR/$SUF:ifconfig_route_post=
=2Etxt
-    if ! check_tentative_state $LOGDIR/$SUF:ifconfig_route_post=2Et=
xt; then
-        printf "$outbuf"
-        exit 1
+    post_cmp=3D$LOGDIR/=
$SUF:ifconfig_route_post=2Etxt
+    get_ifconfig_route >$post_cmp
+    if !=
 check_tentative_state $post_cmp; then
+        # already reported, compare=
 without the tentative flags
+        sed 's/ tentative//g' $post_cmp >$LOG=
DIR/$SUF:ifconfig_route_post_nt=2Etxt
+        post_cmp=3D$LOGDIR/$SUF:ifco=
nfig_route_post_nt=2Etxt
     fi
 
     output -n "compare pre- and post-op=
envpn ifconfig + route=2E=2E=2E"
     if diff $LOGDIR/$SUF:ifconfig_route_p=
re=2Etxt \
-        $LOGDIR/$SUF:ifconfig_route_post=2Etxt >$LOGDIR/$SUF:if=
config_route_diff=2Etxt; then
+        $post_cmp >$LOGDIR/$SUF:ifconfig_rou=
te_diff=2Etxt; then
         output " OK=2E\n"
     else
         output "\=
n\n" "$(cat $LOGDIR/$SUF:ifconfig_route_diff=2Etxt)" "\n"

-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8=
f49c835
Gerrit-Change-Number: 2372
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--uFwdK9sPVKs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">t_client: don&#39;t abort the script on a stuck tentati=
ve state<br><br>Fail only the affected test run instead of exiting the scri=
pt=2E Before<br>openvpn starts, skip the run and clean up=2E While it runs,=
 record the<br>failure and carry on=2E After it stops, run the pre/post com=
parison<br>without the tentative flags=2E<br><br>Github: closes OpenVPN/ope=
nvpn#1161<br>Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835<br>Signed=
-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M tests/t_=
client=2Esh=2Ein<br>1 file changed, 17 insertions(+), 11 deletions(-)<br><b=
r></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/72/2372/1</pre><pre style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;"><span>diff --git a/tests/t_client=2Esh=2Ein b/tests=
/t_client=2Esh=2Ein</span><br><span>index d81cef0=2E=2E39c3a2f 100755</span=
><br><span>--- a/tests/t_client=2Esh=2Ein</span><br><span>+++ b/tests/t_cli=
ent=2Esh=2Ein</span><br><span>@@ -265,7 +265,7 @@</span><br><span> </span><=
br><span> # ----------------------------------------------------------</spa=
n><br><span> # check ifconfig output on whether some address is in &quot;te=
ntative&quot; state</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# =
repeats calling get_ifconfig_route until it does not</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# repeats calling get_ifconfig_route unti=
l it does not, fails after 30s</span><br><span> #  arg1: log file</span><br=
><span> check_tentative_state()</span><br><span> {</span><br><span>@@ -414,=
8 +414,15 @@</span><br><span>     output &quot;save pre-openvpn ifconfig + =
route&quot;</span><br><span>     get_ifconfig_route &gt;$LOGDIR/$SUF:ifconf=
ig_route_pre=2Etxt</span><br><span>     if ! check_tentative_state $LOGDIR/=
$SUF:ifconfig_route_pre=2Etxt; then</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        output &quot;skip rest of sub-tests for test run $S=
UF=2E&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
SUMMARY_FAIL=3D&quot;$SUMMARY_FAIL $SUF&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        exit_code=3D30</span><br><span>         p=
rintf &quot;$outbuf&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        exit 1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if [ -n &quot;$test_cleanup&quot; ]; then</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            echo &quot;cleaning up: &#39;$test=
_cleanup&#39;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            eval $test_cleanup</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        fi</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        continue</span><br><span>     fi</span><br><span> </span><br><spa=
n>     output &quot;\nrun pre-openvpn ping tests - targets must not be reac=
hable=2E=2E=2E&quot;</span><br><span>@@ -523,10 +530,7 @@</span><br><span> =
    # compare whether anything changed in ifconfig/route setup?</span><br><=
span>     output &quot;save ifconfig+route&quot;</span><br><span>     get_i=
fconfig_route &gt;$LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if ! check_tentative_state $LOGDIR/$SUF=
:ifconfig_route=2Etxt; then</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        printf &quot;$outbuf&quot;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        exit 1</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   check_tentative_state $LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><span>=
 </span><br><span>     if [ &quot;$expect_ifconfig4&quot; =3D &quot;-&quot;=
 ]; then</span><br><span>         output &quot;skip ifconfig+route check&qu=
ot;</span><br><span>@@ -563,15 +567,17 @@</span><br><span>     fi</span><br=
><span> </span><br><span>     output &quot;\nsave post-openvpn ifconfig + r=
oute=2E=2E=2E&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_route_post=2Etxt</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    if ! check_tentative_state $L=
OGDIR/$SUF:ifconfig_route_post=2Etxt; then</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        printf &quot;$outbuf&quot;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        exit 1</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    post_cmp=3D$LOGDIR/$SUF:ifconfig_route_pos=
t=2Etxt</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    get_ifco=
nfig_route &gt;$post_cmp</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if ! check_tentative_state $post_cmp; then</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        # already reported, compare witho=
ut the tentative flags</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        sed &#39;s/ tentative//g&#39; $post_cmp &gt;$LOGDIR/$SUF:ifconfi=
g_route_post_nt=2Etxt</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        post_cmp=3D$LOGDIR/$SUF:ifconfig_route_post_nt=2Etxt</span><br><s=
pan>     fi</span><br><span> </span><br><span>     output -n &quot;compare =
pre- and post-openvpn ifconfig + route=2E=2E=2E&quot;</span><br><span>     =
if diff $LOGDIR/$SUF:ifconfig_route_pre=2Etxt \</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        $LOGDIR/$SUF:ifconfig_route_post=2Etxt &g=
t;$LOGDIR/$SUF:ifconfig_route_diff=2Etxt; then</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        $post_cmp &gt;$LOGDIR/$SUF:ifconfig_rout=
e_diff=2Etxt; then</span><br><span>         output &quot; OK=2E\n&quot;</sp=
an><br><span>     else</span><br><span>         output &quot;\n\n&quot; &qu=
ot;$(cat $LOGDIR/$SUF:ifconfig_route_diff=2Etxt)&quot; &quot;\n&quot;</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2372?usp=3Demail">change 2372</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2372?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49=
c835 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2372 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--uFwdK9sPVKs=--


--===============7895281626811367184==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7895281626811367184==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7895281626811367184==--

