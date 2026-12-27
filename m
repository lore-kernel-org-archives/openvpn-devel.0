Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC36606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 11:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eXikE6J/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JULeVgOD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z/NQhH6E;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=I4zbKkjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oRRakaGzSR3nVUn1HHdG9j+DHXN6CBo0KgxiL1OMCC4=; b=eXikE6J/9JeDgDiR1yBcHxyJ1E
	nrQ7vuUSnWdUMR0M1Hc+H0uzrA2ZwVt5Q5SrqFw8pWCrZYrRLNfecfeG0nFnj7h0xTIDVRrQm7tOZ
	al+JtwVVXHY8ERbfmgT0SVcyHFCTcOGcKQclZvp6KeSToaeg4JHm+3t/UMYp/3GxtUPg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhm3d-000000000ly-0Cqu;
	Sun, 27 Dec 2026 11:04:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhm3a-000000000lh-3rWE
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 11:04:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=24nb1kCJKIMinAmivE/OUdZUidpGfks3h4/MKI6h3qU=; b=JULeVgOD6RIRyty5oCNxD96xag
 DBZ/B1a94KNS42CyoZ0L0EyLU1L11IWo9gzAAknga27OPaJA5j8t1ayUXiCKqdy9Zn7EXY7KGia7h
 n2SJUBZXIYwkEWjBlNlaa2Tga1XUEqINW9Rv/yuRC5hXjx/3bETnXTVNTCUqChwTqzZE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=24nb1kCJKIMinAmivE/OUdZUidpGfks3h4/MKI6h3qU=; b=Z/NQhH6E6hyBMRZIkY0gdBwNNM
 6FSU6YCC3IOQAMpkTAThh28Dkr0CJi9qxTLR4H69jVshc14bOEBxsAFxcRDusrVlSLxs05PlUN32I
 z4LONMcgpLyVodmzyRi6IovqFIv+JtC9Y3C0OGSmsuANa2e4Z+fG69TPPnlV64XWmFWc=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhm3Q-000000000Dn-057Q for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 11:04:44 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so1965150f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 03:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798369477; x=1798974277; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=24nb1kCJKIMinAmivE/OUdZUidpGfks3h4/MKI6h3qU=;
 b=I4zbKkjl9sd4p3EYXByoZRUfD2EzNUQCniOU8iETfVm6sUzxESjdbo+/KYhcgL3GBx
 NPothYk5XgscENKOV6Nr5P+9CdpjELzPdEmRSukPMEzTkcyIfSrD876k/b8BM7IM7gE8
 uyaYvGMl8ckB8Wngs30CJUaiY54b1swFmTaPTRXJOvSCCOiyydpJPwHvrwWxiKwT8Vs/
 dzlh8cQJn1in1al0Kdsbf1lrfK8RLtpqtL8xeLymsxish8yqCnVQOAiWhiiazr8o9UHU
 q7K4DzZIY3o7qSy3pllhFVTJPxmq194Qtg2Bpa8GbRsTssMjVXgCCOItbcYJOTcEDHW5
 mdkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798369477; x=1798974277;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=24nb1kCJKIMinAmivE/OUdZUidpGfks3h4/MKI6h3qU=;
 b=YCCe9/u/9MpbAb7kdkqLWp6xVOj1Z2/cqFaTE5E9ia0RQEpPQfvVbDtdfx2AvGRdxe
 iSLnW3uZQ+EX/OKgLUyY37J9NSbJWg2sLN9Hw993g2aFno6fmHZfvReXS76LX/l6Fs0W
 bZ4Rdy8MkHKgPynU/K6xu3pnl7p9pg+SzumWCn9a3v+qFXlbV8a3yVamYteixa8Cen1P
 us44AAsuI1TG8ypdNvVQ4jvXh8lU23qO5wa3H69frWPp6JvEkOFciTSRxk8V0mdKn9yc
 xeaUU50S3WChCn1BsETHGZlpUxL8fbGMPRC72o8J90gAN4rzNSWsMjwPkdUSnCijfBmF
 S5OA==
X-Gm-Message-State: AB4q+uFw0xvI9BE4rmOoth2Clhsc6rZQ5kwYEQSqmJ7jP1E6ustzhqlc
 MaU03WqptLYRf01xi54sz33GF6mcNnvcLUf+Z9WN06fxLoTKoqnvMdPzcDe2N/zSPLiWxrNzTJO
 KcuCMwm3AZwqxxDaTnChLGcSk/lzJLTzl37Aotktxj0OYHrU8pcQfID164KxvsVfggPcX
X-Gm-Gg: AZFdTZdb30PktmR4EX0JZzVtX0VG73oX/aTXajhrlOtYMch2weAQUx/tJRD+3QV64Sa
 PZcInXU3sPe1sOdVgXvyNCx9NErUn7YYHmP96AYjsQfd5RsHfmGSWtKVwAYPMI0Y6efuyyEY0LT
 WD/td3LD4IIYctgEX1oaX2ZxTxPmj3W9NRIBmx60RJRBrFoBppZAQ7BXZEHR1z9yiM/gyrcdDka
 qDcURpDIncxuv6Loqa8Ki1uMwBftCeDP9ZjSb00VfGjuwIZesSWu2JgtjDDEwsWJHH3gErxzP9v
 jEgDBSWxzKCniCW4EZ6lT6ROjr1+wYyE1pA+K2GzaCaTRj7I8WEK5CjzCte1fKGEpradxJZX0Hq
 0QGzm8x4P1b/334Y76jzeg5ZJV0I/QIQPzufXBD1zHDNMo1kLeayEI9W2O1/QJzJiRTLL11UFY/
 OXKFvcHwsk4NXVdlAFQDjmXabO0qV8PvmeU9oIN9AEUkcQfYTDWU3oMxBtulN7jC5QVN8LbVpn5
 AqmHdhwuLgu4ec4+8D47KCkDvxNA7KbZD0Ph4Ymo/v7x4L0MlC/t9bLwT9SWp1qg8ief2ytfCzk
 eOd27IoRmN1dZ6xixLqg9WwIaxOs+ptPnVDKUYYh0GJl9r+xgHlr8Ekfzkpu+w84nDX4jfg8aer
 tJpA8/YyNcvv6LDdPK4fVVUOqWr1S+zX/IZEePFUoNPZdn0w5j2EltMEhisy+CBqO/kT1YUXIf7
 HgM33ZLbwrO9TKmurdi40D33Lhj6pZJ5UN4E9Wig==
X-Received: by 2002:a05:6000:288c:b0:4f1:6ac6:6b64 with SMTP id
 ffacd0b85a97d-4f16ac66c4fmr614263f8f.33.1798369477241; 
 Sun, 27 Dec 2026 03:04:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm33145697f8f.7.2026.12.27.03.04.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 03:04:36 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 11:04:36 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
X-Gerrit-Change-Number: 2480
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2480?usp=email>
X-Gerrit-Commit: 93dfb24811b2bdf0e25958e7991c0a1d079fbcdb
In-Reply-To: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
References: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjI5NDczMDAwLklkNDBkOTllNGI1YTFlYWU0OTVlM2U2NWU3ZDk2ZjhmZjkyMTM5YWFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <abb3ce5078febf31196cb9661c6d017b7a17695e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhm3Q-000000000Dn-057Q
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8683568779552260687=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8683568779552260687==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6rf8BiqXDaE="; charset=UTF-8

--6rf8BiqXDaE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2480?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: plugins: don't hang when =
fork() fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


plugins: don't hang when fork() fails

auth-pam and down-root took a -1 f=
rom fork() for the parent case and
waited for the init response of a child =
that was never created=2E The
control channel is a SOCK_DGRAM socketpair, s=
o closing the other end
does not wake up the reader and openvpn blocked for=
ever=2E

Close both sockets and return an error instead=2E

To test, preloa=
d a fork() that returns -1: loading auth-pam, or the up
call of down-root, =
now fails instead of hanging=2E

Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8=
ff92139aae
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by:=
 Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2480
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


  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/80/2480/2

diff=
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

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
Gerrit-Chan=
ge-Number: 2480
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--6rf8BiqXDaE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2480?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">plu=
gins: don&#39;t hang when fork() fails<br><br>auth-pam and down-root took a=
 -1 from fork() for the parent case and<br>waited for the init response of =
a child that was never created=2E The<br>control channel is a SOCK_DGRAM so=
cketpair, so closing the other end<br>does not wake up the reader and openv=
pn blocked forever=2E<br><br>Close both sockets and return an error instead=
=2E<br><br>To test, preload a fork() that returns -1: loading auth-pam, or =
the up<br>call of down-root, now fails instead of hanging=2E<br><br>Change-=
Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae<br>Signed-off-by: Razvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2480<br>Message-Id: &lt;20261226141432=2E3092-1-gert@greenie=2Emuc=2Ede&gt=
;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforg=
e=2Enet/msg42961=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt;<br>---<br>M src/plugins/auth-pam/auth-pam=2Ec<br>M src/plugins/=
down-root/down-root=2Ec<br>2 files changed, 16 insertions(+), 2 deletions(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/80/2480/2</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/src/plugins/auth-pam/auth=
-pam=2Ec b/src/plugins/auth-pam/auth-pam=2Ec</span><br><span>index 16fd2a1=
=2E=2E6f256b2 100644</span><br><span>--- a/src/plugins/auth-pam/auth-pam=2E=
c</span><br><span>+++ b/src/plugins/auth-pam/auth-pam=2Ec</span><br><span>@=
@ -471,7 +471,14 @@</span><br><span>      */</span><br><span>     pid =3D f=
ork();</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    if (pid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (pid &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        plugin_log=
(PLOG_ERR | PLOG_ERRNO, MODULE, &quot;fork failed&quot;);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        close(fd[0]);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        close(fd[1]);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        goto error;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    else if (pid)</span><br><span>     {</span>=
<br><span>         int status;</span><br><span> </span><br><span>diff --git=
 a/src/plugins/down-root/down-root=2Ec b/src/plugins/down-root/down-root=2E=
c</span><br><span>index cd57189=2E=2Ef8e5315 100644</span><br><span>--- a/s=
rc/plugins/down-root/down-root=2Ec</span><br><span>+++ b/src/plugins/down-r=
oot/down-root=2Ec</span><br><span>@@ -369,7 +369,14 @@</span><br><span>    =
      */</span><br><span>         pid =3D fork();</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        if (pid)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (pid &lt; 0)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            warn(&quot;DOWN-ROOT: fork=
 failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        close(fd[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            close(fd[1]);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            return OPENVPN_PLUGIN_FUNC_ERROR;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        else if (pid)</span><br><span>         {</s=
pan><br><span>             int status;</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2480?usp=3Demail">chang=
e 2480</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2480?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2480 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--6rf8BiqXDaE=--


--===============8683568779552260687==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8683568779552260687==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8683568779552260687==--

