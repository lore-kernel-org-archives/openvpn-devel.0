Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D0A606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hiP7jbeb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e9urscbz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LzgtPJWc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RusWO5WG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cq3QrqtG+GMx5EgxevC5leruGJiJUhKVVCnFeeqQJyU=; b=hiP7jbebNDWWuTDgdzjDqCeOt8
	dZFkjlgFkz7hXztubdUSknT4RCRuCyH4IDSgWwGpO8cNMec0zWNHCbDE/SY6Ojkizoo9TPHzsbprZ
	v97IHzbF5unfWJHiobgoXMK4eVocMk8U7a0R0UCMpqm5tGtHvd94tFyTpMkw9K+cj2As=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXyFM-000000006uc-1lOa;
	Mon, 30 Nov 2026 10:04:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXyFL-000000006uS-1IdU
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:04:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/OnFmoHoRQT8wJLrEME1dr7GOMa5IzQTXrupMQYmimA=; b=e9urscbzJVOts46+0/SNdpgNuA
 HqbpjawoqHBYBUwTBheNmSDtZcqrIcm5qhstrDzpT3LT4bKGszawh7G4gmnjTAIUybrb+/bal6RT+
 bYUO/P4tJdovsZLpL2rfmWuW9x/P5GkZHdzNxxvCzDovfP7q36/VrCMpH6FTszQL5Peo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/OnFmoHoRQT8wJLrEME1dr7GOMa5IzQTXrupMQYmimA=; b=LzgtPJWcz4HEh2+gJxcJ76Rtef
 Y4MZIKiVcZCKy4XR3AiCsmyYoF+aB3qGIAvDhXaKFjjCPpysn/wa7cNREyKjpVQnUaxD8tyuyj2aG
 w1v/AE8Z0IT56MFXCm/dK8Whzty52G3tI6Ky1TFz8cWOyNFRoJlbzOtL67EFsgCOC+eE=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXyFJ-000000007ms-1cI1 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:04:31 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so7205701f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 02:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796033063; x=1796637863; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/OnFmoHoRQT8wJLrEME1dr7GOMa5IzQTXrupMQYmimA=;
 b=RusWO5WG383O0V1JtrSYI2vIT7k97hlerTM0asWTWxXbtR6tfNM8ppZVrVHBoQkPFi
 SFnbUtj5T5UNq/Tx7WJe3muOcbAgfBHC2uYsNfOLZhz0eOPLPAf6WeHecm9dZQF4JAPL
 3JKyYXtU8I5D9wBR61HrUXXa1XZCP05s0kaWu53HDKEaoi2f5yC8EpRSqNK2vGFK4NcA
 QQYWCzBnMPHiGx9sEWoKQjSaGLn01iYG4TOtrn1D6j5Zc6FCVl+W+Vu/mPgHXbRbawsU
 5YBIrok73x6FOo3iMrWTgiYDq5oaesoz6LM3ampb6WQO3hdKx0Pk563mrgCIY/RMPeGS
 6oZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033063; x=1796637863;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/OnFmoHoRQT8wJLrEME1dr7GOMa5IzQTXrupMQYmimA=;
 b=WzT+D7cQB5+0vtRSHydTiLNXvI1dLA2WImRohE3wWRb/mleSM3vOi152v17/EUiMO4
 vmbHIhXF/4lLzBikaQbC+yZchTDJsr2dN2+9/J1QV+LXd3uM+2jPvcFduw1o5b+92z7k
 HTbHVcySFJOsXUuG87R/eOoUHIK5lcCLdymtKDbCOH7cbmBNrS4Yx04eVWS63lq5fkoW
 pJxSu+SzocUIIzOvsev/HrMIU9ptK3eyuWICK/tkomP14bvOwjoQRFBDLXnT7H753XPG
 xn1HdkNyKHyzun6kSkFq5KuJTipTsrGYnvQ/wJrFwPY+OXwKBP8+bz6005Gmvvhb1kux
 J71A==
X-Gm-Message-State: APuU4Z9gl/bZlPGDb5M10awXhStp//KhcIHMx0hw31FXv6CdqRubc/pQ
 FlutZpid5MWNkH0/y1+BdQLwFzx2+wNzE6X9FDZ6UtuW47dNfEsSEyX20F7HJrXVkT4/rA6+pgZ
 Zbgn4XIVw8EKf3NyHJTgNixGRQVRMGda9chJ3Qr2dR4QxuCA/IZfQZsUhMDH5QiBR42ll
X-Gm-Gg: AZFdTZfNh48Ytt0V2JYKr+xGbIV/jNJFap2ywVVURUa5ocV60a28zKgrVcJCXReq8Ki
 mULOPcGP+kJv+rc9hWrMzkO8ZshzK+8LdZfqZGoKsbPUsvGBG+nQ6sliHEIFOGSewOfPbqa3cvJ
 kwABZO8ztzOkzbS0D+k2dxqKL8vZme9Z3XldlKUEw6Lcp5vhwkqvEib0Q4Kynd8XTyAgwKd88d8
 R8mrVgKz8E42Kh0aY6VXGwMRJXN8B3YWqm/XyOI/xKURDf7ShEaE1RGIlceQaCA+bjTkGQDHTZu
 asKkpdf07el5bBo13wPSJpDVpU+AyVNR9WTH6Oqk/0D4x2fU1FWDkbZgg8hFT7KM49zch03pde/
 FEWLQZJrvmwTgHlqszAo7C82DFXP1eXI15daGwAd/ICJcO75Cc+8vLQsU4ZivJS0bZUpcxNaiRu
 AWoGt/Il4V3XLDyPoeDoe0fbI+oryujSJ1kwOCpupQFhJG0M2E83F7IUH4/oxJ4qe4QXQngS91x
 EWiGQd470CBm1B2IuDc8nfZ8X1zDQYARe1JxQ9ChULz6dNZ4Vx5vqigS8Dchom3YGVU8pLnqaQr
 s2SKXPRV5ndJUk0l5pDtxcHbX00vaWGfKCl3iK+OxyK4ap2q750qqFHNZcbEsu9Vxz9tJ+I84wz
 LCDUgZOunBAMZzjR9HNqhX7P+VAkr5PcrT4z7b63RZ8RItSP2lNJV1W3Tn6Rzvqru6E71Z9CUkb
 z9i2qonnzZoPSPN6o=
X-Received: by 2002:a5d:5d0a:0:b0:4a8:eed3:760 with SMTP id
 ffacd0b85a97d-4abb225faa7mr70181869f8f.31.1796033062541; 
 Mon, 30 Nov 2026 02:04:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe48sm58074380f8f.23.2026.11.30.02.04.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:04:22 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 10:04:20 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
X-Gerrit-Change-Number: 2372
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2372?usp=email>
X-Gerrit-Commit: b31c3815de535b14747aa401bbb02acd91a63ee0
In-Reply-To: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
References: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc5Nzg3MDAwLkllNjIyMjFlYjgyNTZhNjY5MWU0ZmNjYWVmMmUxZWIwZThmNDljODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ae82e4d80dabd89e508f384bdc0b5f1554b175f9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXyFJ-000000007ms-1cI1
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0771918519470418279=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0771918519470418279==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dbjxXynk7/Q="; charset=UTF-8

--dbjxXynk7/Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hello Arne Schwabe, Gert Doering, 

I'd like you to reexami=
ne a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2372?usp=3Demail

to look at the new patch set (#2)=2E

The following appr=
ovals got outdated and were removed:
Code-Review-1 by Gert Doering


Change=
 subject: t_client: don't abort the script on a stuck tentative state
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

t_client: don't =
abort the script on a stuck tentative state

Fail only the affected test ru=
n instead of exiting the script=2E Before
openvpn starts, skip the run and =
clean up=2E While it runs, record the
failure and carry on=2E Drop the post=
-openvpn check: anything left over
from openvpn already fails the pre/post =
comparison=2E

Github: closes OpenVPN/openvpn#1161
Change-Id: Ie62221eb8256=
a6691e4fccaef2e1eb0e8f49c835
Signed-off-by: Razvan Cojocaru <razvanc@mailbo=
x=2Eorg>
---
M tests/t_client=2Esh=2Ein
1 file changed, 10 insertions(+), 1=
0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/72/2372/2

diff --git a/tests/t_client=2Esh=2Ein b/tests/t_client=
=2Esh=2Ein
index d81cef0=2E=2E4037d5a 100755
--- a/tests/t_client=2Esh=2Ein=

+++ b/tests/t_client=2Esh=2Ein
@@ -265,7 +265,7 @@
 
 # ------------------=
----------------------------------------
 # check ifconfig output on whethe=
r some address is in "tentative" state
-# repeats calling get_ifconfig_rout=
e until it does not
+# repeats calling get_ifconfig_route until it does not=
, fails after 30s
 #  arg1: log file
 check_tentative_state()
 {
@@ -414,8 =
+414,15 @@
     output "save pre-openvpn ifconfig + route"
     get_ifconfi=
g_route >$LOGDIR/$SUF:ifconfig_route_pre=2Etxt
     if ! check_tentative_st=
ate $LOGDIR/$SUF:ifconfig_route_pre=2Etxt; then
+        output "skip rest =
of sub-tests for test run $SUF=2E"
+        SUMMARY_FAIL=3D"$SUMMARY_FAIL $=
SUF"
+        exit_code=3D30
         printf "$outbuf"
-        exit 1
+   =
     if [ -n "$test_cleanup" ]; then
+            echo "cleaning up: '$test=
_cleanup'"
+            eval $test_cleanup
+        fi
+        continue
  =
   fi
 
     output "\nrun pre-openvpn ping tests - targets must not be rea=
chable=2E=2E=2E"
@@ -523,10 +530,7 @@
     # compare whether anything chang=
ed in ifconfig/route setup?
     output "save ifconfig+route"
     get_ifco=
nfig_route >$LOGDIR/$SUF:ifconfig_route=2Etxt
-    if ! check_tentative_sta=
te $LOGDIR/$SUF:ifconfig_route=2Etxt; then
-        printf "$outbuf"
-     =
   exit 1
-    fi
+    check_tentative_state $LOGDIR/$SUF:ifconfig_route=2E=
txt
 
     if [ "$expect_ifconfig4" =3D "-" ]; then
         output "skip i=
fconfig+route check"
@@ -564,10 +568,6 @@
 
     output "\nsave post-openvp=
n ifconfig + route=2E=2E=2E"
     get_ifconfig_route >$LOGDIR/$SUF:ifconfig=
_route_post=2Etxt
-    if ! check_tentative_state $LOGDIR/$SUF:ifconfig_rou=
te_post=2Etxt; then
-        printf "$outbuf"
-        exit 1
-    fi
 
   =
  output -n "compare pre- and post-openvpn ifconfig + route=2E=2E=2E"
     =
if diff $LOGDIR/$SUF:ifconfig_route_pre=2Etxt \

-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
=
Gerrit-Change-Number: 2372
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@gre=
enie=2Emuc=2Ede>

--dbjxXynk7/Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #2</strong> to this =
change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review-1 by Gert Doering</p><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">t_client: don=
&#39;t abort the script on a stuck tentative state<br><br>Fail only the aff=
ected test run instead of exiting the script=2E Before<br>openvpn starts, s=
kip the run and clean up=2E While it runs, record the<br>failure and carry =
on=2E Drop the post-openvpn check: anything left over<br>from openvpn alrea=
dy fails the pre/post comparison=2E<br><br>Github: closes OpenVPN/openvpn#1=
161<br>Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835<br>Signed-off-b=
y: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M tests/t_client=
=2Esh=2Ein<br>1 file changed, 10 insertions(+), 10 deletions(-)<br><br></pr=
e><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/72/2372/2</pre><pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/tests/t_client=2Esh=2Ein b/tests/t_cli=
ent=2Esh=2Ein</span><br><span>index d81cef0=2E=2E4037d5a 100755</span><br><=
span>--- a/tests/t_client=2Esh=2Ein</span><br><span>+++ b/tests/t_client=2E=
sh=2Ein</span><br><span>@@ -265,7 +265,7 @@</span><br><span> </span><br><sp=
an> # ----------------------------------------------------------</span><br>=
<span> # check ifconfig output on whether some address is in &quot;tentativ=
e&quot; state</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# repeat=
s calling get_ifconfig_route until it does not</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+# repeats calling get_ifconfig_route until it do=
es not, fails after 30s</span><br><span> #  arg1: log file</span><br><span>=
 check_tentative_state()</span><br><span> {</span><br><span>@@ -414,8 +414,=
15 @@</span><br><span>     output &quot;save pre-openvpn ifconfig + route&q=
uot;</span><br><span>     get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_rout=
e_pre=2Etxt</span><br><span>     if ! check_tentative_state $LOGDIR/$SUF:if=
config_route_pre=2Etxt; then</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        output &quot;skip rest of sub-tests for test run $SUF=2E&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        SUMMARY=
_FAIL=3D&quot;$SUMMARY_FAIL $SUF&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        exit_code=3D30</span><br><span>         printf &=
quot;$outbuf&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     exit 1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if [ -n &quot;$test_cleanup&quot; ]; then</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            echo &quot;cleaning up: &#39;$test_cleanu=
p&#39;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     eval $test_cleanup</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   continue</span><br><span>     fi</span><br><span> </span><br><span>     =
output &quot;\nrun pre-openvpn ping tests - targets must not be reachable=
=2E=2E=2E&quot;</span><br><span>@@ -523,10 +530,7 @@</span><br><span>     #=
 compare whether anything changed in ifconfig/route setup?</span><br><span>=
     output &quot;save ifconfig+route&quot;</span><br><span>     get_ifconf=
ig_route &gt;$LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if ! check_tentative_state $LOGDIR/$SUF:ifconf=
ig_route=2Etxt; then</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       printf &quot;$outbuf&quot;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        exit 1</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    chec=
k_tentative_state $LOGDIR/$SUF:ifconfig_route=2Etxt</span><br><span> </span=
><br><span>     if [ &quot;$expect_ifconfig4&quot; =3D &quot;-&quot; ]; the=
n</span><br><span>         output &quot;skip ifconfig+route check&quot;</sp=
an><br><span>@@ -564,10 +568,6 @@</span><br><span> </span><br><span>     ou=
tput &quot;\nsave post-openvpn ifconfig + route=2E=2E=2E&quot;</span><br><s=
pan>     get_ifconfig_route &gt;$LOGDIR/$SUF:ifconfig_route_post=2Etxt</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    if ! check_tentative_s=
tate $LOGDIR/$SUF:ifconfig_route_post=2Etxt; then</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        printf &quot;$outbuf&quot;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        exit 1</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    fi</span><br><span> </span><br><span>=
     output -n &quot;compare pre- and post-openvpn ifconfig + route=2E=2E=
=2E&quot;</span><br><span>     if diff $LOGDIR/$SUF:ifconfig_route_pre=2Etx=
t \</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2372?usp=3Demail">change 2372</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Ie62221eb8256a6691e4fccae=
f2e1eb0e8f49c835 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2372 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--dbjxXynk7/Q=--


--===============0771918519470418279==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0771918519470418279==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0771918519470418279==--

