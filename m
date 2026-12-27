Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96618606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 11:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j12FOBsl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d3ZI0fm9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k/p/r7bg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gcJBr9IE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FcYvGbh94GJCFOTaWg0De2Nz4UKhbvz4tEyBuDsmooI=; b=j12FOBslvrcWiHndKW5SmViMK5
	yfY/345VfK2ayAWa4Qw1cRkZZGLY09ysN61puUtPHSz4yV9gro69Ziu0TQpYsmvnvtdwfddUTF97G
	Rj3g/Jxz3N3H59jPxTbp50z+2YTl2c5rWD+zSaKl9SXq7/+XpRdUhU+ha0GTMUUbp3h4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhm3d-000000008SP-3Rxw;
	Sun, 27 Dec 2026 11:04:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhm3a-000000008SB-3rOa
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 11:04:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h2z9kfmPn9rvF3rbHHF8ME1qBcv7SXnLpmuf/jmkYeM=; b=d3ZI0fm9kW/ne8U9O9DX9qm8So
 hMCa634d7XQIoqo5ex/PIZHb0uYb6z0Nr8wg2RDqN8CyfSKpANz8sp2v3si78yfYcFaeMBD1ycDf+
 rHVvdAtLv0JLojg9pfYcQTQkhy69V4I1DzdF0jvXbgJ3gN35o8UivthgiaBpIDpWPQjw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h2z9kfmPn9rvF3rbHHF8ME1qBcv7SXnLpmuf/jmkYeM=; b=k/p/r7bghlGnTKGQiW45DXh4OM
 Qkb9+FxaP6QuxxGW0ct2IHW7oj9OuF8d4v/kO1CzawG1BuSFx0/m15tRdXAKiBuKU/FTeyH7eHe1M
 jAi/raHuTouarY1UnkdSEHhc/vs1anP3D+MNSD4+Hj1HSUqlKfkntlq62Ewo1oz8LCTo=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhm3Q-0000000023n-3wVa for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 11:04:45 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so40923445e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 03:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798369478; x=1798974278; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=h2z9kfmPn9rvF3rbHHF8ME1qBcv7SXnLpmuf/jmkYeM=;
 b=gcJBr9IEVqR6JxEMnXCh411egxDzmKZFaVq8TUWpFeDi9Sta1C/tQfEg2ofSzNQrXT
 9pslGPUF+Oz6o8WK5g0tjlCqN8dKP1QrbfLdQgMwPOHiASfBHlpQI9xM8YcSxq1+Tg/6
 QSFBUhHO8L8/sxKddV6R7/CBx3llTyMZyEPQ6czdQtgj17XsXCW7CJ5Vm1+nm6jgTzkj
 oKOEoBm1C8npmVXK4gnFX8ZgpocBguJRMOnfNNaEbjsmBS+sKHlJPJws2cHTRHFo8jiI
 gTLKk/m9yIX8L4C6Jk6rXg5QzrFNAg89eSqG3KnE3MFJsjFknB24rp26/5BkU8gO4tCB
 ch7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798369478; x=1798974278;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=h2z9kfmPn9rvF3rbHHF8ME1qBcv7SXnLpmuf/jmkYeM=;
 b=GY8fzPlLldxV2VeT9hHXIAkWM+z5y+bjU3p5TXFcOBWqjegqpg8paUlOhp6vuCzFbT
 PiFnrlG1HwgT9/dXeryrHJ4E/2/59OjCk9UcQAm5FvxgYsfiMKLOXWtYHHr1QkuzTLpI
 dsJRwMyKJ9Zn9UfE/8bFJx0u1lhEGWCjPPWXdg40mO/K8BDbtPUaPi3yKXA+hzTQPtL0
 Jy8J1nIW/r7aomvouS0stfLM+dyiBxOajkDXKFkjn86mHI/K+t48kjjWocmwVqdM7+gc
 gak5//09V+JsMJuPq0VpID3KQO2hw7iWRj23I41qb4HmqFbniya7ng5Io+ntLV/yscJe
 qq7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEV8wWa+/Sn6NIakNQRw7ueAZmn+xmzTicJ3qhsi4tis+I2QRAiAlnkqZxXzB6EFx2CKFJ2G4vY2yn78ShH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGVZijaFLYiavs7FN/WkbYQUy4hSixcVPTUTahei22fqvzk9qd6
 BBe0JYfGnb3AsCPwC0kdjwAUEX0pEDHIl1a5F29pd480iQ4o4xvVfnN8PfHpd2LxuG2mZ1Fl8Rw
 tsLsVyqqI7j+dKsJXTTawgHlbYTWLXm2cH3I356nDRjTaIIBoBbQRlS62qiDECrvt8B9u
X-Gm-Gg: AZFdTZdmMf8/t3cEPS90QafZXtc69adQefy5luzXeilhGKQnMQ4FQIKMnHOM7jkoLvV
 AzOkYPrxo/tmVN3TS9tWC66Ka2BWXoT9WZ8BUTVOwrxpiu8gtTjRNRR2dxZqMUyBsTlhjoG/4Bc
 70SpzOc7RYqHPy/K+Uqxv5fWqSEDe9IVfdbTFExPPHwWVO8GZuRiIEJwsbkM8heza1jmZkjGdbE
 kuVQciVJ9IPz+mte6deqxOAlyUpBp0KdaYodosks0lwn/VVNnL1vhr0dAqLGXXnGoTCUzPgji4W
 FLi8j9xJazhcn3a1gswURmbA/xQfdL4LoYtlZ4/q0GVE7wSdfhCQBVG3LjOBeyinV8Qgoqh0g9A
 4RmyF+73Izfr09F8R7d6eqj4vk7mqu9fppZmNJzTFLcMstqeRD1BkGcjInJpzxRYucu9wr+Q+/I
 RBmVB6+CwsTHPTSGRfi3EKyOoLbPsnPHf+32KquTwr/9uU4hBWN9YPZV/uwEbWZlcfCXE5aSNmW
 iZOjth5tsVAFRV31L1ErNyId44Nh1KN9G/xpipJtmts9jNgAo/kxQ5+ekOXcfHKjstvt0HkjIrV
 a/AHfFEIXYoxvJ4yHd+mAwivEXwynBnbXjwZ0XsL2b0tDzjm54ejrEJDFONy5iaLZS+axSNDgnU
 5d28IKzvlBpD1aDL/U9oNxf+cWcvZASTN1zrOrx/O508Y2RbaUhPQNd0TNn5HGjwiP6hBtAUAAB
 tdJyOH6sgLzfUkw+t2Em4biNe04HcHuuL0P81Krg==
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id
 5b1f17b1804b1-4bdcf8ce2f8mr268442015e9.19.1798369478063; 
 Sun, 27 Dec 2026 03:04:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm577039315e9.15.2026.12.27.03.04.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 03:04:37 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 11:04:37 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
X-Gerrit-Change-Number: 2480
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2480?usp=email>
X-Gerrit-Commit: 93dfb24811b2bdf0e25958e7991c0a1d079fbcdb
In-Reply-To: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
References: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjI5NDczMDAwLklkNDBkOTllNGI1YTFlYWU0OTVlM2U2NWU3ZDk2ZjhmZjkyMTM5YWFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <abb3ce5078febf31196cb9661c6d017b7a17695e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhm3Q-0000000023n-3wVa
Subject: [Openvpn-devel] [S] Change in openvpn[master]: plugins: don't hang
 when fork() fails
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
Content-Type: multipart/mixed; boundary="===============1251082770133191416=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1251082770133191416==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1/h2p1HEEf4="; charset=UTF-8

--1/h2p1HEEf4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2480?usp=3Demail )

Change subject: plugins: don't hang when fo=
rk() fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

p=
lugins: don't hang when fork() fails

auth-pam and down-root took a -1 from=
 fork() for the parent case and
waited for the init response of a child tha=
t was never created=2E The
control channel is a SOCK_DGRAM socketpair, so c=
losing the other end
does not wake up the reader and openvpn blocked foreve=
r=2E

Close both sockets and return an error instead=2E

To test, preload a=
 fork() that returns -1: loading auth-pam, or the up
call of down-root, now=
 fails instead of hanging=2E

Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff9=
2139aae
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2480
Message-Id: <20261226141432=2E3092-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42961=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/plugins/auth-pam/auth-pam=2Ec
M src/plugins/down-roo=
t/down-root=2Ec
2 files changed, 16 insertions(+), 2 deletions(-)




diff =
--git a/src/plugins/auth-pam/auth-pam=2Ec b/src/plugins/auth-pam/auth-pam=
=2Ec
index 16fd2a1=2E=2E6f256b2 100644
--- a/src/plugins/auth-pam/auth-pam=
=2Ec
+++ b/src/plugins/auth-pam/auth-pam=2Ec
@@ -471,7 +471,14 @@
      */
=
     pid =3D fork();
 
-    if (pid)
+    if (pid < 0)
+    {
+        plug=
in_log(PLOG_ERR | PLOG_ERRNO, MODULE, "fork failed");
+        close(fd[0])=
;
+        close(fd[1]);
+        goto error;
+    }
+    else if (pid)
   =
  {
         int status;
 
diff --git a/src/plugins/down-root/down-root=2Ec=
 b/src/plugins/down-root/down-root=2Ec
index cd57189=2E=2Ef8e5315 100644
--=
- a/src/plugins/down-root/down-root=2Ec
+++ b/src/plugins/down-root/down-ro=
ot=2Ec
@@ -369,7 +369,14 @@
          */
         pid =3D fork();
 
-      =
  if (pid)
+        if (pid < 0)
+        {
+            warn("DOWN-ROOT: f=
ork failed");
+            close(fd[0]);
+            close(fd[1]);
+      =
      return OPENVPN_PLUGIN_FUNC_ERROR;
+        }
+        else if (pid)
 =
        {
             int status;
 

-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2480?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
G=
errit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
Gerrit-Change-Nu=
mber: 2480
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--1/h2p1HEEf4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2480?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">plugins: don&#39;t hang when fork(=
) fails<br><br>auth-pam and down-root took a -1 from fork() for the parent =
case and<br>waited for the init response of a child that was never created=
=2E The<br>control channel is a SOCK_DGRAM socketpair, so closing the other=
 end<br>does not wake up the reader and openvpn blocked forever=2E<br><br>C=
lose both sockets and return an error instead=2E<br><br>To test, preload a =
fork() that returns -1: loading auth-pam, or the up<br>call of down-root, n=
ow fails instead of hanging=2E<br><br>Change-Id: Id40d99e4b5a1eae495e3e65e7=
d96f8ff92139aae<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2480<br>Message-Id: &lt;20261=
226141432=2E3092-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-a=
rchive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42961=2Ehtml<br>Sig=
ned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/pl=
ugins/auth-pam/auth-pam=2Ec<br>M src/plugins/down-root/down-root=2Ec<br>2 f=
iles changed, 16 insertions(+), 2 deletions(-)<br><br></pre>
<pre style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git =
a/src/plugins/auth-pam/auth-pam=2Ec b/src/plugins/auth-pam/auth-pam=2Ec</sp=
an><br><span>index 16fd2a1=2E=2E6f256b2 100644</span><br><span>--- a/src/pl=
ugins/auth-pam/auth-pam=2Ec</span><br><span>+++ b/src/plugins/auth-pam/auth=
-pam=2Ec</span><br><span>@@ -471,7 +471,14 @@</span><br><span>      */</spa=
n><br><span>     pid =3D fork();</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    if (pid)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (pid &lt; 0)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        plugin_log(PLOG_ERR | PLOG_ERRNO, MODULE, &quot;fork failed=
&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        clo=
se(fd[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
lose(fd[1]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 goto error;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (pid)</sp=
an><br><span>     {</span><br><span>         int status;</span><br><span> <=
/span><br><span>diff --git a/src/plugins/down-root/down-root=2Ec b/src/plug=
ins/down-root/down-root=2Ec</span><br><span>index cd57189=2E=2Ef8e5315 1006=
44</span><br><span>--- a/src/plugins/down-root/down-root=2Ec</span><br><spa=
n>+++ b/src/plugins/down-root/down-root=2Ec</span><br><span>@@ -369,7 +369,=
14 @@</span><br><span>          */</span><br><span>         pid =3D fork();=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     if (pid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (pid &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
warn(&quot;DOWN-ROOT: fork failed&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            close(fd[0]);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            close(fd[1]);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return OPENVPN_PLUGIN_FUNC_ER=
ROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        else if (pid)</sp=
an><br><span>         {</span><br><span>             int status;</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2480?usp=3Demail">change 2480</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2480?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2480 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> =
Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>

</body></html>
--1/h2p1HEEf4=--


--===============1251082770133191416==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1251082770133191416==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1251082770133191416==--

