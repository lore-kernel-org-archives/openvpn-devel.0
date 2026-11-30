Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52046606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=c23O4kpP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=T8qypRrt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iBt+jzgB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZpYN4/kJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I+W0eU2UbwbnNbpoO3quOfJkcP35o40SRbzpz6tKq/E=; b=c23O4kpPlMJ5cnjjFALntEE4Er
	EWvjZgUGRe4vk90a5S46NrDBmgZ/jS6dqCaG/ai/KCmd0vzleEkNXctx7LBCSBfRowW23MXd7rYIs
	bmKHidLlkVO68BqJnd0/MdTNZd7y7eHDw9GIpn6jzL67cGnfzJ6fXZlBMtj2j7kSGKio=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3R2-000000000IF-070e;
	Mon, 30 Nov 2026 15:36:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY3R0-000000000I0-0JRt
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:36:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kc6d0R9KQNcvn/m85VqHYrjx9G/WrJJk4aO0W5evQBg=; b=T8qypRrtcb5Yyy6qHMln24nH6E
 LBpATKxseKxDvuObMDDlKCZ9W3e++f0Jybac2v3Fk5NNryHfDJhX1wSgndfaPvRBHQSv6ikOzi28v
 Ao+WsZ3QRTzHadNgE76vakkAzVLKI8YYA9CQCLsy95mCYrP5riceUdmGkumiL/GqoMcM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kc6d0R9KQNcvn/m85VqHYrjx9G/WrJJk4aO0W5evQBg=; b=iBt+jzgBDMFq7Yd8tlJmQrClKC
 43HpLG/c+uvhjXW+GP5uIrHL1D6WZ5gFD/VCPsEHpQTuTWSJh/F+Eg2NltTgIt0fKQ0mDvSC04FIA
 b/0T3AJAlzB8vZ5tMM7lghLaKh9CeuECZOErzOyC5B24yUdv/ONyb/O0v4MoYA65aQTw=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY3Qx-000000007le-2UoZ for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:36:54 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so7684987f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796053005; x=1796657805; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Kc6d0R9KQNcvn/m85VqHYrjx9G/WrJJk4aO0W5evQBg=;
 b=ZpYN4/kJvzsnEp0Foedbkm7jhKlbLn5Qj6dYCDkLxNg3CMybXWkGZxMyi/0yww1mpD
 ll/ej0n0pRuvmoW+JstbAdGQsRSdZppAeAJhzetPKR3Lj0mQyJ9ipe44FERcwUd3IaV/
 2ze0j1sjF6WgjsMxTdtFJVBJWQTiNecfs7r4/pPXPIWxJRtSdEr5q4egagIaAVT4T1bO
 eEo7mbFOFpyBVLMpW9ebUlp6+O+cX2VS8ncrhDek+1VOfQ6VDvPQP9NK4qk7DWZ6rkub
 OFvlLKPkRnuMC+3R99kaxI1Oq+bP30b1SUMZF8msuKjyMYFd+0uhQBiSUS1gI1e3eUFK
 A9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053005; x=1796657805;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Kc6d0R9KQNcvn/m85VqHYrjx9G/WrJJk4aO0W5evQBg=;
 b=EIxSUOwwKCzNq74qhiEwf5ZDJ8mx12cARYTsWaoh3D6YaU3NUPUrh9uf6xZjm7vrHN
 7v3TX7wvb4y98maXNP/cY2ZJnxnDxCvcpQpGBjtwn+T3Jla5Pg95OLo4BU/ZscRN3v1O
 4gmY6WXFeCrPDHHfhd/6jPmrmGLjZYQoFsa4E0XNOjRmDIGb5fQyvMFKkzzuHX7NULr1
 wHAz9wcO+wyG1+Ifh+Krdu1JJlVltBeWZVz05Grah9eoSNfU5ZCQtb7sOnepzwccRb5S
 d2WQFiY/RTKoIAFg0JqBDMotpCW3o5SzFB+tf38/sJ3kxG/NaZhwi7K1LvovDWwZGSzE
 AAzg==
X-Forwarded-Encrypted: i=1;
 AL+hErEuVRvkYBaKoXaMVJHm3hyP8RnNON+Q9JM7c6AM/lE+ZnyTOyyG8nuStJf0Hc94ooekaeeukgajI1msaZmc@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8455zd9+1SjEye5dBzi1aH84iFsDPFV6UOQqbWUHnT9t13MESc
 b9O/jP3DSCcLy653V6enqQslh0goQNVDzR3w+MjUF1PUCZv3Zp0uHpz4KhLwDbav3YBz48mpoZp
 CKJSFjiVdpUOgN/q7E5HcrfZ6Ikd/5HxnqQF5vPstuj6BQ23wVlIS9j+JOsHQeuL+KdBq
X-Gm-Gg: AZFdTZcpff6bR11g3ZmaExXpSzdk4nYqjtWbCsYVUPEIiBaFHPGU1M+WQcUZJyjBM8r
 H9bpOE04a2CEP55bGSub3tZ8bC+V+BMh33ZUR2IGH1SJxYEUIXqNr7AydR9l/8zZgT0yuBXzGNr
 RphBHjOBI5RXORCZWyAiv0fTn9QwOpieKB5ye733kB7xlmPLGwGUL/9Q5cd5Mvnc7FaMuBoxRe3
 ZsPfkMwmYKRfbdBWVigatOvAb8JoPBMJYz3HZaKJvqnhO9EG8qHekyoQ+0ZCEQ9JQmagN11jXTU
 723aKwEw9zmq90s68XY8W1l1iFX7pLHUkbm395WBUTo4J3ReJv9BSBxzMrnEkxGTlnwBr5j7Yya
 i3LtRldyC/0M5W65ftJKsYJorp6nMyjetyQijP5uAUHA6muN4OS///HbJI6MqIQI2iSKYCsIi67
 akhWcXovoGJw3RXmo6kkm+w8FnSPNHheNSVKnOK09jQCPcZ3147y3BM0ktE9eX1EJTxOfr7HwPf
 Q33hfF/YWRd3JR4NF+blN4/5psib2z8Fmrr00BKZttcT/3tWfh185/yDxH7t65c1n25fkIrI/Dq
 VUOeVc9ntp5/zTQror62F9a553P8RNdfd7bIUtv8FzHyUb+QwQ89epnx9ZqvF/Yz4n//1LcqrkW
 9v80+he+88TPlVo1nlVDKPjjEdHp2ZpgwC70QBJnnd2blTco6jpup4NnClqIxZlxpdMN282p3IJ
 lD6Ua78sYxbK5YRmo=
X-Received: by 2002:a05:600c:8486:b0:4a6:4d6b:a840 with SMTP id
 5b1f17b1804b1-4bb88819468mr688737685e9.31.1796053004736; 
 Mon, 30 Nov 2026 07:36:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d1bsm67525653f8f.8.2026.11.30.07.36.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:36:44 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:36:43 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
X-Gerrit-Change-Number: 2372
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2372?usp=email>
X-Gerrit-Commit: 337675cb94154edb39050c63f95214ba4195f74f
In-Reply-To: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
References: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc5Nzg3MDAwLkllNjIyMjFlYjgyNTZhNjY5MWU0ZmNjYWVmMmUxZWIwZThmNDljODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7e60a798acd2374b6f442cd40ed9d32f577a1a78-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY3Qx-000000007le-2UoZ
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9065153466128940297=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9065153466128940297==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7dlx5ahmKOg="; charset=UTF-8

--7dlx5ahmKOg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2372?usp=3Demail )

Change subject: t_client: don't abort the s=
cript on a stuck tentative state
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

t_client: don't abort the script on a stuck tentative s=
tate

Fail only the affected test run instead of exiting the script=2E Befo=
re
openvpn starts, skip the run and clean up=2E While it runs, record the
f=
ailure and carry on=2E Drop the post-openvpn check: anything left over
from=
 openvpn already fails the pre/post comparison=2E

Github: closes OpenVPN/o=
penvpn#1161
Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
Signed-off=
-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
372
Message-Id: <20261130104318=2E21428-1-gert@greenie=2Emuc=2Ede>
URL: htt=
ps://lore=2Ekernel=2Eorg/openvpn-devel/20261130104318=2E21428-1-gert@greeni=
e=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M te=
sts/t_client=2Esh=2Ein
1 file changed, 10 insertions(+), 10 deletions(-)


=


diff --git a/tests/t_client=2Esh=2Ein b/tests/t_client=2Esh=2Ein
index d8=
1cef0=2E=2E4037d5a 100755
--- a/tests/t_client=2Esh=2Ein
+++ b/tests/t_clie=
nt=2Esh=2Ein
@@ -265,7 +265,7 @@
 
 # -------------------------------------=
---------------------
 # check ifconfig output on whether some address is i=
n "tentative" state
-# repeats calling get_ifconfig_route until it does not=

+# repeats calling get_ifconfig_route until it does not, fails after 30s
 =
#  arg1: log file
 check_tentative_state()
 {
@@ -414,8 +414,15 @@
     out=
put "save pre-openvpn ifconfig + route"
     get_ifconfig_route >$LOGDIR/$S=
UF:ifconfig_route_pre=2Etxt
     if ! check_tentative_state $LOGDIR/$SUF:if=
config_route_pre=2Etxt; then
+        output "skip rest of sub-tests for te=
st run $SUF=2E"
+        SUMMARY_FAIL=3D"$SUMMARY_FAIL $SUF"
+        exit_=
code=3D30
         printf "$outbuf"
-        exit 1
+        if [ -n "$test=
_cleanup" ]; then
+            echo "cleaning up: '$test_cleanup'"
+       =
     eval $test_cleanup
+        fi
+        continue
     fi
 
     output=
 "\nrun pre-openvpn ping tests - targets must not be reachable=2E=2E=2E"
@@=
 -523,10 +530,7 @@
     # compare whether anything changed in ifconfig/rout=
e setup?
     output "save ifconfig+route"
     get_ifconfig_route >$LOGDIR=
/$SUF:ifconfig_route=2Etxt
-    if ! check_tentative_state $LOGDIR/$SUF:ifc=
onfig_route=2Etxt; then
-        printf "$outbuf"
-        exit 1
-    fi
+=
    check_tentative_state $LOGDIR/$SUF:ifconfig_route=2Etxt
 
     if [ "$e=
xpect_ifconfig4" =3D "-" ]; then
         output "skip ifconfig+route check=
"
@@ -564,10 +568,6 @@
 
     output "\nsave post-openvpn ifconfig + route=
=2E=2E=2E"
     get_ifconfig_route >$LOGDIR/$SUF:ifconfig_route_post=2Etxt
=
-    if ! check_tentative_state $LOGDIR/$SUF:ifconfig_route_post=2Etxt; the=
n
-        printf "$outbuf"
-        exit 1
-    fi
 
     output -n "compa=
re pre- and post-openvpn ifconfig + route=2E=2E=2E"
     if diff $LOGDIR/$S=
UF:ifconfig_route_pre=2Etxt \

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2372?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
Gerrit-Change-Number: =
2372
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>

--7dlx5ahmKOg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2372?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">t_client: don&#39;t abort the scri=
pt on a stuck tentative state<br><br>Fail only the affected test run instea=
d of exiting the script=2E Before<br>openvpn starts, skip the run and clean=
 up=2E While it runs, record the<br>failure and carry on=2E Drop the post-o=
penvpn check: anything left over<br>from openvpn already fails the pre/post=
 comparison=2E<br><br>Github: closes OpenVPN/openvpn#1161<br>Change-Id: Ie6=
2221eb8256a6691e4fccaef2e1eb0e8f49c835<br>Signed-off-by: Razvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372<b=
r>Message-Id: &lt;20261130104318=2E21428-1-gert@greenie=2Emuc=2Ede&gt;<br>U=
RL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261130104318=2E21428-1-gert=
@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt;<br>---<br>M tests/t_client=2Esh=2Ein<br>1 file changed, 10 insert=
ions(+), 10 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;"><span>diff --git a/tests/t_client=2Esh=
=2Ein b/tests/t_client=2Esh=2Ein</span><br><span>index d81cef0=2E=2E4037d5a=
 100755</span><br><span>--- a/tests/t_client=2Esh=2Ein</span><br><span>+++ =
b/tests/t_client=2Esh=2Ein</span><br><span>@@ -265,7 +265,7 @@</span><br><s=
pan> </span><br><span> # --------------------------------------------------=
--------</span><br><span> # check ifconfig output on whether some address i=
s in &quot;tentative&quot; state</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-# repeats calling get_ifconfig_route until it does not</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+# repeats calling get_ifconfi=
g_route until it does not, fails after 30s</span><br><span> #  arg1: log fi=
le</span><br><span> check_tentative_state()</span><br><span> {</span><br><s=
pan>@@ -414,8 +414,15 @@</span><br><span>     output &quot;save pre-openvpn=
 ifconfig + route&quot;</span><br><span>     get_ifconfig_route &gt;$LOGDIR=
/$SUF:ifconfig_route_pre=2Etxt</span><br><span>     if ! check_tentative_st=
ate $LOGDIR/$SUF:ifconfig_route_pre=2Etxt; then</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        output &quot;skip rest of sub-tests for=
 test run $SUF=2E&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        SUMMARY_FAIL=3D&quot;$SUMMARY_FAIL $SUF&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        exit_code=3D30</span><br><spa=
n>         printf &quot;$outbuf&quot;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        exit 1</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if [ -n &quot;$test_cleanup&quot; ]; then</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            echo &quot;cleaning up=
: &#39;$test_cleanup&#39;&quot;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            eval $test_cleanup</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        fi</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        continue</span><br><span>     fi</span><br><span> </s=
pan><br><span>     output &quot;\nrun pre-openvpn ping tests - targets must=
 not be reachable=2E=2E=2E&quot;</span><br><span>@@ -523,10 +530,7 @@</span=
><br><span>     # compare whether anything changed in ifconfig/route setup?=
</span><br><span>     output &quot;save ifconfig+route&quot;</span><br><spa=
n>     get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    if ! check_tentative_state $L=
OGDIR/$SUF:ifconfig_route=2Etxt; then</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        printf &quot;$outbuf&quot;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        exit 1</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    fi</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    check_tentative_state $LOGDIR/$SUF:ifconfig_route=2Etxt</span>=
<br><span> </span><br><span>     if [ &quot;$expect_ifconfig4&quot; =3D &qu=
ot;-&quot; ]; then</span><br><span>         output &quot;skip ifconfig+rout=
e check&quot;</span><br><span>@@ -564,10 +568,6 @@</span><br><span> </span>=
<br><span>     output &quot;\nsave post-openvpn ifconfig + route=2E=2E=2E&q=
uot;</span><br><span>     get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_rout=
e_post=2Etxt</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if ! =
check_tentative_state $LOGDIR/$SUF:ifconfig_route_post=2Etxt; then</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        printf &quot;$outbuf&q=
uot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        exit 1</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    fi</span><br><span> =
</span><br><span>     output -n &quot;compare pre- and post-openvpn ifconfi=
g + route=2E=2E=2E&quot;</span><br><span>     if diff $LOGDIR/$SUF:ifconfig=
_route_pre=2Etxt \</span><br></pre><p>To view, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail">change 2372</a>=2E To uns=
ubscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie62221eb8256a6691=
e4fccaef2e1eb0e8f49c835 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2372 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--7dlx5ahmKOg=--


--===============9065153466128940297==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9065153466128940297==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9065153466128940297==--

