Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122DF606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 20:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gmj8VNYd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Nj1nKE4U;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DBDDJmwa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=crCu+ZSN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ChIvFYPrM4/meP68It+Ecp19VKNEb86eJ6BeG8Zt2mc=; b=gmj8VNYdPI6Y+mZEArM7t9DgkE
	U1EEXatrEbv1oll5Ie3hV1GAWb1pmTCxgq2KYIazGoEDI4C7FhhPP7JUQXSXnaStuMso9UpxDT6kZ
	GkEHbTgF3fZw5+k5PNtFKJkhTyFs2kcSzr9I1KjNTxHypf9tSNCU5xUgoWkFDjHnyRjU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhBdM-0000000039m-1YPh;
	Fri, 25 Dec 2026 20:11:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhBdL-0000000039g-1e6L
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 20:11:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XvYN0zmH7SgQyeegoZySQ2x5C6jShYSugqcgtpRTs/A=; b=Nj1nKE4UsiEaI9NeApUModbeKq
 LtbGctZX9waz05PN28FyHxc8i+Sd7rAd7iuJtplQ9emi2stO+SW0h1rY1mv/10agzMzkQ3ClzmXYR
 M9f4OXJI7Vd/3pgwv2wcnmctUdaH9ANyahwibBPHJowQQD/i03KUx5DL9EWwwKToFTsQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XvYN0zmH7SgQyeegoZySQ2x5C6jShYSugqcgtpRTs/A=; b=DBDDJmwauX9xkFrPpnF09tJt9U
 EILs1BLnaZRusJ+XjLD/JJJiLw4qIvbBByoU4oiq8R2SNfuYykeVkSGgFRAjpMmf+3BiK2jF0BpUc
 AmKA2bTQMP5OFHQCT3BufvlFkwtPvs0ebo7D58jm7n8xjqi9x+lkLSjqLOzuN0l0Nfyg=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhBdK-000000000sH-28qi for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 20:11:23 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso34472755e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 12:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798229476; x=1798834276; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XvYN0zmH7SgQyeegoZySQ2x5C6jShYSugqcgtpRTs/A=;
 b=crCu+ZSNT4TQ++xS6wpMMPuXDGr6ZCFM97sER4TI6m+j4UXcE/4UfT0lyfdlFuprfK
 T6kw1f7wIrWsKEEblHgS+v2OO97Z8HK3xVEcQKPj6OF9/HEeQXcyVeOj/KVZCD9M5S8d
 /W3g8cUsTwu5I6N836c4wKAHq14QEUz2bY3wm+IdLY14oEqrBmXK5bv25hHB7czjBdWj
 sok+6nBwplqnv6bJhv+yXFHjUHAjJb5714kO6s/vPIdLIr3EYY1BPbaQSuh0HzxyaTM1
 ctGGwbt1Pnm/EZomsZp6ln7mtOgCUdAr3RLQG3uzLhb8freYI37SCZ2FXgTRRglhzOr9
 kRhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798229476; x=1798834276;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XvYN0zmH7SgQyeegoZySQ2x5C6jShYSugqcgtpRTs/A=;
 b=iq9MSym/fIO4Oh6l8wKs8PyHEVE0eE6gj0t/z2IGbUIkIf006xauRQwxb5AmzwLWQT
 0BUEDnZZoURruevJGA8MCrmHMQLTIpE5JC1eZb1+qQLm95LPTDXi7Bg1qUaLDUgaLQ6a
 bUnVNmpuO8NoDc/GqSUxHnI65q9EObYt7JfWijrfdQfbGSKcNyq8apcFuKz+/94QtAfb
 lF4x0ZoDieH42v1RXSgpe48xomKsSlOg6/OmOuEVvIBIXIMYz6pxNgbRdsqJoYN7kbLP
 26KFCL/Eg57v7c6W71Xq//X4aOXq+9E82nUirEQCoRQCnm1MtRcziyHIL8eQOSHfB2it
 V6PQ==
X-Gm-Message-State: AB4q+uHpJQr0kOwhNAuzD+4XM8Ez8UCFlJwdLA3RJA5M1XweqxtBWXvV
 1c155OBRDglVll2glW9xrtj5yWSH6NTfUql/8S93I0TEL72mmvc5gms5xYNaYtWlY1h1mpgGYgs
 zsQtLuA8XIUyxnbdJiH718CGjLmU+smxeDK9COKTDTUXsH/jYwInHSb9VWPflA9XUOggZ1f97jL
 j2/nXhoA==
X-Gm-Gg: AZFdTZdwSzxJLOi4ehrItXATz994NAD4zy3FISoj5TWOeoR6uydIGPsyddiYKICaQnI
 D924gKKXqIgJQiaOiNRDItM7K5Q5J/2eBlf1MFu0zy7vTC+GVw0G68Tfx9wTT0p/tpY2MOzPJdd
 RG14WcG8HFAUQl2tZtFO85rTv733jqXGYQCFfQREk0/KEo1INbsu7ZJSK9UPJJemeMDFO1Yard0
 ImM1GLO2mUn736RNGPMZjJvKiIOTCy/EPDQV4pC5si5QURLZa1O3UP6rTeVSfnoXmipSnwgW835
 9VRV8YB7uffbAbDxz5AJ+tSIfdqmESrySan61oG/Zt3d9ST5sZXpiu9amIt38YPcujnkzd+zRAy
 ltvf9q/8VGLzSxrNzrzpZcHPrdJgLRj/cvNvPFgG+EUVlPeGYLL24PsM7x/pqXanVyoRQmn9sCg
 zpYtft+cxF8tBfOm6hxsn2pRY/ob9HyI6U7h83XzhdmHpxKIjhs4QT9Ay2U26UE6M8ka87kg584
 EPVbiOCm7fCp2lIWnLPeeHhyxFMRSSjTh1n6TFBBH7egCWAodLY45rVENVwE/FbuXTWYneIceBT
 KuSEyWK5TuHz35tz3+HlbjuPZa07cpjhcYPEGGoRfjq48Zviw4X+aGBl36Bk2VsKUSufbaWnbX/
 xZNSEZZG15c2MBPaXKjeQx50LnEg2h20iaUZZw/T66fqsWdHIbJxTDskEaaIKi7ITwUKBvEUF/x
 /T509Xgov1VqyhYPQ5nIntzCEScqyPhPGiXkG2Bg==
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id
 5b1f17b1804b1-4bdd50c4597mr155976565e9.28.1798229475354; 
 Fri, 25 Dec 2026 12:11:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm533054665e9.0.2026.12.25.12.11.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 12:11:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 20:11:14 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
X-Gerrit-Change-Number: 2480
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2480?usp=email>
X-Gerrit-Commit: 23975ef16388ea665358b5ffad53c293a7bfd45c
References: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjI5NDczMDAwLklkNDBkOTllNGI1YTFlYWU0OTVlM2U2NWU3ZDk2ZjhmZjkyMTM5YWFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0fe9ef0e1ad22c54b346e2771c316932cd7dac10-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhBdK-000000000sH-28qi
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2459088753106838074=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2459088753106838074==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Wk0OJ3zF9uI="; charset=UTF-8

--Wk0OJ3zF9uI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2480?usp=3Demail

to review the following change=2E
=


Change subject: plugins: don't hang when fork() fails
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

plugins: don't hang when fork()=
 fails

auth-pam and down-root took a -1 from fork() for the parent case an=
d
waited for the init response of a child that was never created=2E The
con=
trol channel is a SOCK_DGRAM socketpair, so closing the other end
does not =
wake up the reader and openvpn blocked forever=2E

Close both sockets and r=
eturn an error instead=2E

To test, preload a fork() that returns -1: loadi=
ng auth-pam, or the up
call of down-root, now fails instead of hanging=2E

=
Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
Signed-off-by: Razvan =
Cojocaru <razvanc@mailbox=2Eorg>
---
M src/plugins/auth-pam/auth-pam=2Ec
M =
src/plugins/down-root/down-root=2Ec
2 files changed, 16 insertions(+), 2 de=
letions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/80/2480/1

diff --git a/src/plugins/auth-pam/auth-pam=2Ec b/src/plugi=
ns/auth-pam/auth-pam=2Ec
index 16fd2a1=2E=2E6f256b2 100644
--- a/src/plugin=
s/auth-pam/auth-pam=2Ec
+++ b/src/plugins/auth-pam/auth-pam=2Ec
@@ -471,7 +=
471,14 @@
      */
     pid =3D fork();
 
-    if (pid)
+    if (pid < 0)
+=
    {
+        plugin_log(PLOG_ERR | PLOG_ERRNO, MODULE, "fork failed");
+ =
       close(fd[0]);
+        close(fd[1]);
+        goto error;
+    }
+  =
  else if (pid)
     {
         int status;
 
diff --git a/src/plugins/down=
-root/down-root=2Ec b/src/plugins/down-root/down-root=2Ec
index cd57189=2E=
=2Ef8e5315 100644
--- a/src/plugins/down-root/down-root=2Ec
+++ b/src/plugi=
ns/down-root/down-root=2Ec
@@ -369,7 +369,14 @@
          */
         pid =
=3D fork();
 
-        if (pid)
+        if (pid < 0)
+        {
+         =
   warn("DOWN-ROOT: fork failed");
+            close(fd[0]);
+            =
close(fd[1]);
+            return OPENVPN_PLUGIN_FUNC_ERROR;
+        }
+  =
      else if (pid)
         {
             int status;
 

-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2480?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff9=
2139aae
Gerrit-Change-Number: 2480
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--Wk0OJ3zF9uI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2480?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">plugins: don&#39;t hang when fork() fails<br><br>auth-p=
am and down-root took a -1 from fork() for the parent case and<br>waited fo=
r the init response of a child that was never created=2E The<br>control cha=
nnel is a SOCK_DGRAM socketpair, so closing the other end<br>does not wake =
up the reader and openvpn blocked forever=2E<br><br>Close both sockets and =
return an error instead=2E<br><br>To test, preload a fork() that returns -1=
: loading auth-pam, or the up<br>call of down-root, now fails instead of ha=
nging=2E<br><br>Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae<br>Sig=
ned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/p=
lugins/auth-pam/auth-pam=2Ec<br>M src/plugins/down-root/down-root=2Ec<br>2 =
files changed, 16 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/80/2480/1<=
/pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/src/plugins/auth-pam/auth-pam=2Ec b/src/plugins/auth-p=
am/auth-pam=2Ec</span><br><span>index 16fd2a1=2E=2E6f256b2 100644</span><br=
><span>--- a/src/plugins/auth-pam/auth-pam=2Ec</span><br><span>+++ b/src/pl=
ugins/auth-pam/auth-pam=2Ec</span><br><span>@@ -471,7 +471,14 @@</span><br>=
<span>      */</span><br><span>     pid =3D fork();</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (pid)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (pid &lt; 0)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        plugin_log(PLOG_ERR | PLOG_ERRNO, MODULE=
, &quot;fork failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        close(fd[0]);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        close(fd[1]);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        goto error;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  else if (pid)</span><br><span>     {</span><br><span>         int status;=
</span><br><span> </span><br><span>diff --git a/src/plugins/down-root/down-=
root=2Ec b/src/plugins/down-root/down-root=2Ec</span><br><span>index cd5718=
9=2E=2Ef8e5315 100644</span><br><span>--- a/src/plugins/down-root/down-root=
=2Ec</span><br><span>+++ b/src/plugins/down-root/down-root=2Ec</span><br><s=
pan>@@ -369,7 +369,14 @@</span><br><span>          */</span><br><span>     =
    pid =3D fork();</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        if (pid)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        if (pid &lt; 0)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            warn(&quot;DOWN-ROOT: fork failed&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            close(fd[0]);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            close(fd[1]);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            return OPE=
NVPN_PLUGIN_FUNC_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  else if (pid)</span><br><span>         {</span><br><span>             int=
 status;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2480?usp=3Demail">change 2480</a>=2E To unsubscribe, =
or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2480?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Id40d99e4b5a1eae495e3e65e=
7d96f8ff92139aae </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2480 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Wk0OJ3zF9uI=--


--===============2459088753106838074==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2459088753106838074==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2459088753106838074==--

