Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CA1606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YGKpHOxY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TLjMItO/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bxRyZ1ok;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Rib4dogZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QsyArZAT6+epcNB3iEftFdj+vHryTkQoll6xmjEpa30=; b=YGKpHOxY/sTRxPdvCn9P/7SJlf
	y/BQMqQd8s6oVekNaM2Ie1R9lJeAdIgFJPgjE0iwjayJmCuDYi7tPmWRq0XE6h22436ukJSIH6nV8
	WxRM2q3Qcrt9lM3zOKvKmssgB8RLAPpA9ZnxS2aN1JDFFXZJ7U6FA5HhxfgnUtx4yPw4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd4g0-000000005QA-3pxZ;
	Mon, 14 Dec 2026 11:57:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd4fv-000000005Pw-45r1
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:57:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JpmUj6XZdHQTC4C0QTQ5453xqCDARfL7iYmMM6oayfI=; b=TLjMItO/PJyDj54/eVfC/Oq/98
 SYXWhoVXd8TZcZJ4tQ6ygFBLAWix/Hs7hmhtmv2y2plwNcPjw/pnODiV0MFIvyVrUL6uikVjFkDij
 o3Qgzxau+DyyA4eU1caT66KA6U96GZbqQQF8OS3nHlPJCnp6Cnff+F7VbzdoKE8aKalU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JpmUj6XZdHQTC4C0QTQ5453xqCDARfL7iYmMM6oayfI=; b=bxRyZ1okAh54Bm38kY838N31uU
 qV1Z/bc9m3C0nQtJ6Xm6zIGsWAQsEeIrHnEjuA11uB2ELXK8xiUkSELCtJpvwwmdaxsQAtFkc5qAP
 rsn8FpSsg4qDAoOI367bzCEcbDhuDvButWycTqYWfVv3PWwEcq0/YlwhDoIM9bPEm5QA=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd4fu-000000005Ny-1qRU for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:57:03 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so2347886f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797249416; x=1797854216; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JpmUj6XZdHQTC4C0QTQ5453xqCDARfL7iYmMM6oayfI=;
 b=Rib4dogZTItaTsacxPI0AMQkVZAiXhcgVzy8f0qPEX+c9xNyLKaTIvrvFqxAm+eM9T
 tQSqAnUadTUBL5qGsGPysxBMz5ZJcHpQAaxjmCDa/LyxY5mzyw3ah+qeaocbw88Y4aKg
 IKd2tTkNtACkZN0DOtfvV0PAGsXWDcAMo8ei2AclppkwcgsHN+ZXvuc1dRZ3UrDGRk9M
 MCVRG3ElrkMhaL3n0Bz9uU5QN3PIv5RoIH9I2gYMsakOymyEqkDQoh/pfiJ1dwyvUIso
 JHUmqMQZ2We+c7ilifXFCrMUcMIgbmCAb1/Iej2ZnFkD1BhwMEs0PaA7EkS5+geklaHw
 wOpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249416; x=1797854216;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JpmUj6XZdHQTC4C0QTQ5453xqCDARfL7iYmMM6oayfI=;
 b=KgBYrybnqgNjh1r+dv/JDYE65fgNgtP3FsHPihBId7pFUGm+DL8Sgd96R5E8Oj51oY
 Jo/XERYiaSgZw1RgHuEOfOsor9jxsoixcQnUsvF809QXA2EWAK/XrwbxkMb3To5cxCRI
 gg9JRacMj6tc+2V97jiIe12E3BuvkCOX45h5j1JVBqaE2AIz6Eaa6HXJugI7FxP92gRW
 NoVijNmMAk42uC0BKUnNPyrEXxgmHLwN7i1MSihwS5mdwnl8pgBQ4J8L8CDlhi4PFOQF
 tLkAz+0ht8sO7RyJ7R7Zm7dhdetjX/8jb3Cx+A694rFpSiXXX6hHTW1S0UQqLH7+rB57
 BOGw==
X-Gm-Message-State: AB4q+uGNW2TgCeZkyx1nLfqHDmlKaCRvW05hCR0oeE0OF7DPdV/2rXDR
 nvvaOhPdWU6koeZkxyHgoGGi/No6pjNdRaO2EmFnzzoriKU2jme6fndQGNHFTKoF7GSKwfNF7r5
 5u4D2hohwJwMWquaLIX9rKFIUeCPdcnmjyCONDL/p/cNiL2J4ZLmjGcr3Q4pkOzMuqySr
X-Gm-Gg: AZFdTZfN3RP+nhry7bBsS4RYkM2p/uKEiTpQl49DtE0mltePp8C3p2uao1zRgsYhFe9
 UXTbOf708IU8/NWYwM6lZfetv6VEk20jz/oPrYELEW+MyEl79+o2SMNtw5QxFC//V88sK0R/sNC
 1lYOkst5s/Vj2cqdMUR6AREH1zqAjCwGVUk2LqMi8HCF+ljvJn3A4wwJ7PIfrmyh9tUCEXKId8o
 cIYToRc4uAsQt5OykjH8p5uq1/K31r0hPsi384zBktgYNSXCaRX8WM4h48bEQQkRBT83uo7c6nc
 xBwuUffDnye3EulSpNwgUhIAc7rcA/WrHPEZMFW1jPVMkJ2+gE1mio6yYlx1SHEvaL7qHl8OsZ0
 9VrAWnUhY3hLmxKb3cKfxBiSzlsw7KGYLp4yjigEA1ZQ26qOx07Rq1RDcF/ymBKZzAkUKFzrWOz
 o7JaYbGeQbciuP75swKMNkrGTssDNe+FT9TouZq9gbLKTSnKfY4oFHbs8AjI6jyjPfJwTG0aBcq
 lDrkMyNHpubZzIHHNzhNV8UZuEuhesOWfkdujpMMSbByMW4Hmu+aNLtEr8rqUUkOqiqkmEE9TPj
 cpIeOfw6+KR5njPqYZol31abtnLXTSMvet+AWW195A0X3k94ysrpvr/hPJWLehGv+HbdKHhPR0a
 ugZ/wLRNpUD8eB5fjzIe9OeWLX2mZe5m2f1Dbf2Mbx3NJwRAsJdkTgHoMLR+VDeGEJb3CuRiCdx
 OZGZdA//dQrZT+Zh2looVpwGnFBI8qXPDDJSg2bGMxAJORCa+uF8U4Hwvm0eg=
X-Received: by 2002:a05:6000:3113:b0:4e3:8a1b:5c90 with SMTP id
 ffacd0b85a97d-4e559d47442mr9803084f8f.35.1797249415536; 
 Mon, 14 Dec 2026 03:56:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209425sm9644233f8f.10.2026.12.14.03.56.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:56:54 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:56:54 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
X-Gerrit-Change-Number: 2413
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2413?usp=email>
X-Gerrit-Commit: 1532eff45863b790c220ecfc290aa09803cb98a9
In-Reply-To: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
References: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NjQ2NzQwMDAwLklmMDdhN2IxMmRhNDRhYWRkMzc3Y2YxMzQ1NzkwOThiZDU5MzNlN2Q5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <80a7d55d89624c57ecdb70f466f2c52db1d75eb7-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd4fu-000000005Ny-1qRU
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8184675225458159135=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8184675225458159135==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2ju9xoDXTUE="; charset=UTF-8

--2ju9xoDXTUE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2413?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: status: don't stop writin=
g after a line that is too long
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

status: don't stop writing after a line that is too lon=
g

status_printf() sets so->errors when a line does not fit in 512 bytes,
a=
nd then skips every later line=2E The --status file's status_output
lives u=
ntil restart, so on a PKCS#11 build a client with a long username
leaves th=
e file empty from then on=2E For management status, the rest of
the output,=
 including END, is lost=2E

Skip only the long line, and warn the first tim=
e=2E A new truncated flag
makes status_close() still report it=2E Write err=
ors stay sticky, so a
short write is never followed by more output=2E

Brok=
en since 6cd276ba ("status_printf function will now set error flag
on outpu=
t truncation or failure of write() to write the expected number
of bytes=2E=
")=2E

Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
Signed-off-by: =
Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413
M=
essage-Id: <20261214100927=2E27372-1-gert@greenie=2Emuc=2Ede>
URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42667=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/ope=
nvpn/status=2Ec
M src/openvpn/status=2Eh
2 files changed, 9 insertions(+), =
2 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/13/2413/2

diff --git a/src/openvpn/status=2Ec b/src/openvpn/statu=
s=2Ec
index 0a3fc019=2E=2E4912f87 100644
--- a/src/openvpn/status=2Ec
+++ b=
/src/openvpn/status=2Ec
@@ -189,7 +189,7 @@
     bool ret =3D true;
     if=
 (so)
     {
-        if (so->errors)
+        if (so->errors || so->trunca=
ted)
         {
             ret =3D false;
         }
@@ -233,7 +233,13 @@=

 
         if (stat < 0 || stat >=3D STATUS_PRINTF_MAXLEN)
         {
-   =
         so->errors =3D true;
+            if (!so->truncated)
+           =
 {
+                msg(M_WARN, "WARNING: skipping status lines longer than=
 %d characters",
+                    STATUS_PRINTF_MAXLEN - 1);
+         =
   }
+            so->truncated =3D true;
+            return;
         }
 =

         if (so->msglevel >=3D 0 && !so->errors)
diff --git a/src/openvpn/=
status=2Eh b/src/openvpn/status=2Eh
index 4c01d75=2E=2Eb96b14b 100644
--- a=
/src/openvpn/status=2Eh
+++ b/src/openvpn/status=2Eh
@@ -62,6 +62,7 @@
    =
 struct event_timeout et;
 
     bool errors;
+    bool truncated; /* a lin=
e was too long and skipped */
 };
 
 struct status_output *status_open(cons=
t char *filename, const int refresh_freq, const int msglevel,

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: If07a7b12da44aadd377cf134579=
098bd5933e7d9
Gerrit-Change-Number: 2413
Gerrit-PatchSet: 2
Gerrit-Owner: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Em=
uc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=


--2ju9xoDXTUE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2413?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">sta=
tus: don&#39;t stop writing after a line that is too long<br><br>status_pri=
ntf() sets so-&gt;errors when a line does not fit in 512 bytes,<br>and then=
 skips every later line=2E The --status file&#39;s status_output<br>lives u=
ntil restart, so on a PKCS#11 build a client with a long username<br>leaves=
 the file empty from then on=2E For management status, the rest of<br>the o=
utput, including END, is lost=2E<br><br>Skip only the long line, and warn t=
he first time=2E A new truncated flag<br>makes status_close() still report =
it=2E Write errors stay sticky, so a<br>short write is never followed by mo=
re output=2E<br><br>Broken since 6cd276ba (&quot;status_printf function wil=
l now set error flag<br>on output truncation or failure of write() to write=
 the expected number<br>of bytes=2E&quot;)=2E<br><br>Change-Id: If07a7b12da=
44aadd377cf134579098bd5933e7d9<br>Signed-off-by: Razvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&g=
t;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413<br>Messag=
e-Id: &lt;20261214100927=2E27372-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: http=
s://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg426=
67=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br=
>---<br>M src/openvpn/status=2Ec<br>M src/openvpn/status=2Eh<br>2 files cha=
nged, 9 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/13/2413/2</pre><pre =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>di=
ff --git a/src/openvpn/status=2Ec b/src/openvpn/status=2Ec</span><br><span>=
index 0a3fc019=2E=2E4912f87 100644</span><br><span>--- a/src/openvpn/status=
=2Ec</span><br><span>+++ b/src/openvpn/status=2Ec</span><br><span>@@ -189,7=
 +189,7 @@</span><br><span>     bool ret =3D true;</span><br><span>     if =
(so)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        if (so-&gt;errors)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        if (so-&gt;errors || so-&gt;truncated)</span><br><span=
>         {</span><br><span>             ret =3D false;</span><br><span>   =
      }</span><br><span>@@ -233,7 +233,13 @@</span><br><span> </span><br><s=
pan>         if (stat &lt; 0 || stat &gt;=3D STATUS_PRINTF_MAXLEN)</span><b=
r><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         so-&gt;errors =3D true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            if (!so-&gt;truncated)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                msg(M_WARN, &quot;WARNING: skipping s=
tatus lines longer than %d characters&quot;,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                    STATUS_PRINTF_MAXLEN - 1);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            so-&gt;truncated =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  return;</span><br><span>         }</span><br><span> </span><br><span>    =
     if (so-&gt;msglevel &gt;=3D 0 &amp;&amp; !so-&gt;errors)</span><br><sp=
an>diff --git a/src/openvpn/status=2Eh b/src/openvpn/status=2Eh</span><br><=
span>index 4c01d75=2E=2Eb96b14b 100644</span><br><span>--- a/src/openvpn/st=
atus=2Eh</span><br><span>+++ b/src/openvpn/status=2Eh</span><br><span>@@ -6=
2,6 +62,7 @@</span><br><span>     struct event_timeout et;</span><br><span>=
 </span><br><span>     bool errors;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    bool truncated; /* a line was too long and skipped */</=
span><br><span> };</span><br><span> </span><br><span> struct status_output =
*status_open(const char *filename, const int refresh_freq, const int msglev=
el,</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2413?usp=3Demail">change 2413</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: If07a7b12da44aadd377cf134=
579098bd5933e7d9 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2413 </div>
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

</body></html>
--2ju9xoDXTUE=--


--===============8184675225458159135==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8184675225458159135==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8184675225458159135==--

