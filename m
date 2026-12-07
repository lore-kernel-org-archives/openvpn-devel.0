Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838C6606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ONhGvSYz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LStQMhrz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AmeCttNx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QaGYg1rq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Pv8qunOcviZ4yqcaxqc16r2XRrJ+av6gf2BniQ10bro=; b=ONhGvSYz6oGXajYaMQjEclGlem
	lpLcQaxqKmE+rXiR1qUrYqFoRJuo574BkRUxOl2HenCQ0NTJ0I2Qg1T3EFPlZOpBhA0X8X4nRORd7
	DQlhqn/paOmekfASLlNEyiNCxu/KKI5BQ5p497HsPA986FM+Nb047OhgnK0xWboazTPs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaXtT-000000006Qw-3M0d;
	Mon, 07 Dec 2026 12:32:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaXtS-000000006Qp-1zXn
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 12:32:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mLpJcvP8TvSLBaUHL/G5yqz0xOFI1iH+RUKbTsIsEzY=; b=LStQMhrztBoMm5BxXsHLPCWDJd
 2rlhIH976xamyxA+RIvnLDrwJW1VF/jhs2cF0oEkwv53q9QWUgN8jIKNUbChO3wbIRpu3kGC10ruZ
 LgyLfdnhUBnF0zBDcW5EVH8lw+wAuMF/zwpQCxqcainrlUipwAJBaLA5PGaUmcnpTn4A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mLpJcvP8TvSLBaUHL/G5yqz0xOFI1iH+RUKbTsIsEzY=; b=AmeCttNxCD699YCDEAB3b4x6h9
 B3O7hYcLJq14QI+4yjs2QMQ/xFiKn2netXoNB1mDVi7IlXQtKtO+nKcmOinpQtAd8B9U4WAGChign
 yJBseLbW2P8CGle3Llq3sFT7TQap+GzZGtygRTm9+nPwkYFRchtdW5tcePHT7qT9uq5g=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaXtO-000000002aX-1Y5N for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 12:32:34 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso2740067f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 04:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796646744; x=1797251544; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mLpJcvP8TvSLBaUHL/G5yqz0xOFI1iH+RUKbTsIsEzY=;
 b=QaGYg1rq/csMAuSUeVktLUYP7Oth9YZgxZwoFeTZe3ElKrbJR7GXOQ/ikQGHqGCt6Q
 MokftuuyPnksaAzug7lz2ADsHAzCg0SaSmUwOXv2xti0Qon1+JkUXSu4O6vgHxSUstQU
 SBGojV1snRWuWWwva0gaEXDCztJ+HHWsxPcymN+1aO+T1IHJChUqUy6AlSMBznsPo7Fv
 H976UD9Lj8CGsvf0TWw6GRZOFMYhgZSrv0ew8oQEn1nvFYrr8brplY5PnSkQzOlKdAMw
 WUp7ONdVapLxnWmxo/dSRcGeaayi0JVuqpV/zhu7+eze71nyz8U5/+aoDJaaftWKCENo
 L92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796646744; x=1797251544;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mLpJcvP8TvSLBaUHL/G5yqz0xOFI1iH+RUKbTsIsEzY=;
 b=d13f1FwX0PxoRK4IoQMrcOrxsBeAAPoGeyy6GkqPCiQ5OTjHwo8S762uBY6gMf8ljS
 QlPIdyPnV4cjXYEhOdr0kjSNJPON+RvUyyGRPNjC9eoXaL3JYyc/0/OHxzvDPv+se8uM
 dn9RXhYLQTwCDazvIdPCXnQh822IVoP2QzgN3FbOGcf0SgsSDIec0MxLpb5HBsqVjqre
 NgXXCdjgb2ap2qrngs/ZWa/FC6g4gY1ZSP8AmjLvzJt99E92vjgInzmllZUtgUxm9178
 1QtZ/UYTlolNOkuWv0IN2MLQBXv7tzPYmyvaiOKdYm3yMdx5MjFqtb42cQoBr3z8qUwB
 Rm2A==
X-Gm-Message-State: AB4q+uFSeOwghJBidCOBV8GHwlnhJiYTmPZSPi7a87YTBbHFQC/paIHH
 4yF6GHqIuf2u2T+J62pyMihm35jZIFu4n+S5cr0attEGyvoiRTQQIgn0A4tsTMsqk+iwkOjhAWc
 80aEtVBtG/edPyjrXGuoQsuZemxnRBaJuJVeOGIIdLwlyBDJC9sYds9qhP3vtmXKC3PFF
X-Gm-Gg: AZFdTZeYLnan3INV1ND04RJkudrQG6ncyd7FZ6J7N05Uq/is5UeIN+iQwk9sIV1tVo1
 Rkg9caF5vFuoy/0hByClYPEY8kAcSYvT1QvvTJXcgbK76ryNxTqeDCa/3HumfKE+WhlCpA9FjzS
 08WKt0qt9sPCowwQlmPI9Sp1B3Ur930OtwQdD3Cdc3H3V/rT8/CN/nEcp4C+CkdtSjqhwHDWR0W
 T/byvqhKZE1wrtY/InXcSugCukuf7Dfn9wQAiyr2tPbvsYiXf5pwD6JDvbUoC1l/MnHMG+hGJ/S
 Ldo1sDBO6M219fct/r+uYyhjtL3YHRBRhM1IthQFp/6tkiQ1iniOR/Oiyc6FvY9zp3HbZry909i
 CxVMtye1DN2pI+SYw1PCVl0wuG0IjGnKg4LbBlSt4YzudZOdW8RIgdIiR9o38uyA1u1pevaoUHw
 1PnUO3zcGTakOAFyticSq2IZR8vNgw5YR+Tgax5M3TYfMIKGj/xUGe+S5BB21GWle1KFtYLlWjR
 +kGcy7xek2b41C1clXVOD0GcweFlRbBVu8bEWnBowg4aMZ47bNOV4Qgo6poArr7QnPJBXiJzCmM
 R7neq/MqvZXtnKpPaDBoKOpWS5LM8YZFBSpvQtPyhZvYb7/ZSdy1uhX7S6VNuFOwAQNSZCuD1pz
 iwCUN38fNxM5p4fKz18QONzikPCAEeX0fy/OolN4d8h/d84DdDW4zp9qYm3Vs9y3bPtrSu04GvX
 iuQZdywvDNKLfEmg==
X-Received: by 2002:a5d:5f08:0:b0:48c:4658:602b with SMTP id
 ffacd0b85a97d-4d1e8db79edmr19846950f8f.10.1796646743531; 
 Mon, 07 Dec 2026 04:32:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d87sm23002074f8f.40.2026.12.07.04.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:32:23 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 12:32:22 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
X-Gerrit-Change-Number: 2413
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2413?usp=email>
X-Gerrit-Commit: ddbcf7ab6d4f69726c753d1d938cb10db302df30
References: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NjQ2NzQwMDAwLklmMDdhN2IxMmRhNDRhYWRkMzc3Y2YxMzQ1NzkwOThiZDU5MzNlN2Q5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9744d4eae0c061d52c1a0cab869742a651f35dec-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaXtO-000000002aX-1Y5N
Subject: [Openvpn-devel] [S] Change in openvpn[master]: status: don't stop
 writing after a line that is too long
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
Content-Type: multipart/mixed; boundary="===============4831076554884067961=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4831076554884067961==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QHHG4VxprYw="; charset=UTF-8

--QHHG4VxprYw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2413?usp=3Demail

to review the following change=2E
=


Change subject: status: don't stop writing after a line that is too long
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

status: don't=
 stop writing after a line that is too long

status_printf() sets so->error=
s when a line does not fit in 512 bytes,
and then skips every later line=2E=
 The --status file's status_output
lives until restart, so on a PKCS#11 bui=
ld a client with a long username
leaves the file empty from then on=2E For =
management status, the rest of
the output, including END, is lost=2E

Skip =
only the long line, and warn the first time=2E A new truncated flag
makes s=
tatus_close() still report it=2E Write errors stay sticky, so a
short write=
 is never followed by more output=2E

Broken since 6cd276ba ("status_printf=
 function will now set error flag
on output truncation or failure of write(=
) to write the expected number
of bytes=2E")=2E

Change-Id: If07a7b12da44aa=
dd377cf134579098bd5933e7d9
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=
=2Eorg>
---
M src/openvpn/status=2Ec
M src/openvpn/status=2Eh
2 files chang=
ed, 9 insertions(+), 2 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/13/2413/1

diff --git a/src/openvpn/status=
=2Ec b/src/openvpn/status=2Ec
index 0a3fc019=2E=2E4912f87 100644
--- a/src/=
openvpn/status=2Ec
+++ b/src/openvpn/status=2Ec
@@ -189,7 +189,7 @@
     bo=
ol ret =3D true;
     if (so)
     {
-        if (so->errors)
+        if (=
so->errors || so->truncated)
         {
             ret =3D false;
       =
  }
@@ -233,7 +233,13 @@
 
         if (stat < 0 || stat >=3D STATUS_PRINTF=
_MAXLEN)
         {
-            so->errors =3D true;
+            if (!so-=
>truncated)
+            {
+                msg(M_WARN, "WARNING: skipping =
status lines longer than %d characters",
+                    STATUS_PRINTF=
_MAXLEN - 1);
+            }
+            so->truncated =3D true;
+        =
    return;
         }
 
         if (so->msglevel >=3D 0 && !so->errors)
d=
iff --git a/src/openvpn/status=2Eh b/src/openvpn/status=2Eh
index 4c01d75=
=2E=2Eb96b14b 100644
--- a/src/openvpn/status=2Eh
+++ b/src/openvpn/status=
=2Eh
@@ -62,6 +62,7 @@
     struct event_timeout et;
 
     bool errors;
+ =
   bool truncated; /* a line was too long and skipped */
 };
 
 struct stat=
us_output *status_open(const char *filename, const int refresh_freq, const =
int msglevel,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2413?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: ne=
wchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If0=
7a7b12da44aadd377cf134579098bd5933e7d9
Gerrit-Change-Number: 2413
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>

--QHHG4VxprYw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">status: don&#39;t stop writing after a line that is too=
 long<br><br>status_printf() sets so-&gt;errors when a line does not fit in=
 512 bytes,<br>and then skips every later line=2E The --status file&#39;s s=
tatus_output<br>lives until restart, so on a PKCS#11 build a client with a =
long username<br>leaves the file empty from then on=2E For management statu=
s, the rest of<br>the output, including END, is lost=2E<br><br>Skip only th=
e long line, and warn the first time=2E A new truncated flag<br>makes statu=
s_close() still report it=2E Write errors stay sticky, so a<br>short write =
is never followed by more output=2E<br><br>Broken since 6cd276ba (&quot;sta=
tus_printf function will now set error flag<br>on output truncation or fail=
ure of write() to write the expected number<br>of bytes=2E&quot;)=2E<br><br=
>Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9<br>Signed-off-by: Raz=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/status=
=2Ec<br>M src/openvpn/status=2Eh<br>2 files changed, 9 insertions(+), 2 del=
etions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/13/2413/1</pre><pre style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/statu=
s=2Ec b/src/openvpn/status=2Ec</span><br><span>index 0a3fc019=2E=2E4912f87 =
100644</span><br><span>--- a/src/openvpn/status=2Ec</span><br><span>+++ b/s=
rc/openvpn/status=2Ec</span><br><span>@@ -189,7 +189,7 @@</span><br><span> =
    bool ret =3D true;</span><br><span>     if (so)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (so-&gt;err=
ors)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (so-=
&gt;errors || so-&gt;truncated)</span><br><span>         {</span><br><span>=
             ret =3D false;</span><br><span>         }</span><br><span>@@ -=
233,7 +233,13 @@</span><br><span> </span><br><span>         if (stat &lt; 0=
 || stat &gt;=3D STATUS_PRINTF_MAXLEN)</span><br><span>         {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            so-&gt;errors =3D t=
rue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if =
(!so-&gt;truncated)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          msg(M_WARN, &quot;WARNING: skipping status lines longer than %d c=
haracters&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                 STATUS_PRINTF_MAXLEN - 1);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            so-&gt;truncated =3D true;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span>  =
       }</span><br><span> </span><br><span>         if (so-&gt;msglevel &gt=
;=3D 0 &amp;&amp; !so-&gt;errors)</span><br><span>diff --git a/src/openvpn/=
status=2Eh b/src/openvpn/status=2Eh</span><br><span>index 4c01d75=2E=2Eb96b=
14b 100644</span><br><span>--- a/src/openvpn/status=2Eh</span><br><span>+++=
 b/src/openvpn/status=2Eh</span><br><span>@@ -62,6 +62,7 @@</span><br><span=
>     struct event_timeout et;</span><br><span> </span><br><span>     bool =
errors;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool tru=
ncated; /* a line was too long and skipped */</span><br><span> };</span><br=
><span> </span><br><span> struct status_output *status_open(const char *fil=
ename, const int refresh_freq, const int msglevel,</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3D=
email">change 2413</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2413?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div=
>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D=
"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> G=
errit-Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9 </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Number: 2413 </div>
<div style=3D"display=
:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner=
: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</=
body></html>
--QHHG4VxprYw=--


--===============4831076554884067961==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4831076554884067961==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4831076554884067961==--

