Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61093606A321
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UsbsQLpb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gApKB+MR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=m4nsw+Rb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cQkUPoOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4+Y1dRHFSeW/xIUE/wFgdnePBc2yt6nWlS8F/+MMCkM=; b=UsbsQLpbNLAUP0MczPyZSM42Po
	y/oWqjtkNqWTz4PiB/j5mFMUNncjQ9XnzaCLEjrvjhJkRNA/nivljs9eu/AfCEA0VNzVWjFu+MYLN
	B4kR4AA5T3814LhTDOeW4h21qgSarZP5voZNF8xou61Q8jrGRG8EubZjWJPi6M+2mALc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaI3c-0000000069u-0QGP;
	Sun, 06 Dec 2026 19:38:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaI3a-0000000069n-2q8h
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:37:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AMY9JoajJLHopbCzb/+/pEWJAQU71VqupCItVY7iMIo=; b=gApKB+MRYBE/fAtKV/XgEdTfCF
 lz1VeQhzCaHlupPJ7a7PXBs9jXVezhivCbBPWYPtD79K7jAg2fnGqrUyDocfuJ5/daF0FXEl42NkC
 z5ppWpZA619D3lRthvj0y7I9utZyhrPpI7R1mnOdGbw/crGTwIAf+LR2kumt6ikGu+UI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AMY9JoajJLHopbCzb/+/pEWJAQU71VqupCItVY7iMIo=; b=m4nsw+RbKYJVKlDOO9ZEj5g19J
 jAS8ZnWRw4d6frgwWTGB4MLtwcUM6X9PFLCGjRKUAX1V9/E1Wtemnq3Y+0crEe+wQaxAN6d5Oi0sE
 1d9iTojG0kz08GAouRs8xJJBPc9QuuDJzXdsKKk7qsbT4g+P907g70mAgzgJmSOJc8gY=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaI3Z-000000005Vt-3I5l for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:37:58 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so2087511f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796585871; x=1797190671; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AMY9JoajJLHopbCzb/+/pEWJAQU71VqupCItVY7iMIo=;
 b=cQkUPoOZmpfop35SCHfgaENVLqrqA4r+kkx5VBt7760ZFObSdWUaOAbOEHhyC/teU2
 Qlw+2Tb/MycupFm5/rql3zuOZjXA1iyrWiI8cTNMTz+sHNdNDURZ4dhz4siWyh00EkF4
 nVoEU2UYv+Y7jopoLkbMpRn7ItqQbrgJPvYep8LNrKCdjEegiRf/vzdQYeMeVzOdoAbz
 /dydyZ+qpiDxcVXhCZiCBWlgzPYdKdwMQdyhIDKy4XNqNr9I2zElFdvyMzp+LZGlFY5F
 9LOqonlCT/l3bPMjsZQvkFwNAhw2ALv4t1t5lgNs4btM6MVMI7woSWLCUT8H3bwKVj7S
 d8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796585871; x=1797190671;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AMY9JoajJLHopbCzb/+/pEWJAQU71VqupCItVY7iMIo=;
 b=xuepIM48ZOr8XdXYYAbj4zq/Y+CYdNl0BhII18leltQWISz8KXJkbi9m/C+z9wfC1m
 L1KR01B0dDcqsEp0PzKLz0FtcwLRVNfCRlESJcF3J8HCgjG/83FCmWxcaB+Ry63GiOzT
 ZNcNAMfsRmm34fBw+LcdhuJj8CgpuYv87HL4AupvQqn9vog5JaDn8Iyc6yf3kst32GLa
 inG4ISjxfeOxNrSk8rdwojZJA2yaOsWTvMLU7zB1/QU4lC5pXV7jSoB4oP0dJkqHrTma
 LmjvX//HwCODRB23UTgJP3HaJGmXMt4XLnJv0ObIvcg+fZ+szILyyEzPppFf2OQJPNQK
 UQHA==
X-Gm-Message-State: AB4q+uF9VY9/aLKJIlo+InfKx398olq+7ygsrsVN5tPSoDmAjJVecrfa
 N1wwb8oLLprsFakCObdATg2HwOlFppHIjkfyDWJAt4ujmcfZVm1q21TxDHjCgr8rNzsOY/rIIwI
 HgRxxbtq6CYuNe7AitUXNHt7Sb1pd5cLp3yBMT00L92THqK/W/2lSJCEONsykxZorkxEn
X-Gm-Gg: AZFdTZfbW+bgFtEkjQZnqxPsd1proqVXcGNMiHH43zgLqK9q0jQMkOWE3zBQIaaIJXD
 v9QQ3g+j4eF4xh27Xd7jnH3Sc350QQbVpE3p18P/g4eyp0kg/+TbeyY5X0wBfXD8aPun93jbFEo
 FTDywrZkCpnYMUovwt8XHOwPZhsu4xnOU2ib/ARSE3/Yx0EaA1uKUJkOsJJZnge4njFHsQjo23c
 5VGEk1uFc+Ivd/C1XFMkM4CP+wjPRUaXBn3GpuoQ3W0Fszzdy1hutHciAVfKAcFF927ThcmQst3
 UKe75td+6NSNRzJczcYtXYnXE07f8CRoryInPFF5EAp0BrWaCA+tJkI97edNZBUvb0GrqYV1Bx+
 CBZ1kT0ufk8/CBSSF4/DxoBars1NwU/JUmpIaTMOl1Q+s2ZAgJKBxBEjVMP2+6xjMOJqPvxI7zJ
 Ivu3aE8tJ67RSpktc/T2r5LglTl3NCv5F9qQqDCpaormU601KylQ71WWI7qdAzSJJlULkAIUnqw
 3NPfMS79E+XQfMAbg0HTT23muuBQr5+vgb90qNhXn0o63xBUnp+S6Z8f76+sdv/E7hBn9CrWw5s
 q8i7nuAQLW/TpXgSJlH4jJ+26ou01kzBVpfiCI7hMOG1/FYkENnqBu2Um+su5sAjqeGNWm0LtZP
 9zBWvszP+hSXO6ecpo0lykDaGA/2ad9R5hnobG7s3MWFxQjRG34U4O3/5XCLsUkdbmE1KRd3jjP
 N9FLxO37o/BfD3qQ==
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4d1dcb0ce87mr16950929f8f.0.1796585871026; 
 Sun, 06 Dec 2026 11:37:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8aadsm19178361f8f.18.2026.12.06.11.37.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:37:50 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 19:37:49 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
X-Gerrit-Change-Number: 2412
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2412?usp=email>
X-Gerrit-Commit: a43ffa9ad10a26be9a4a66184ca556898408c87b
In-Reply-To: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
References: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgzODc3MDAwLkllODRjNmFiMDFmYTdhOGI4MTJiMmM3ODViOGY2YmJhMWFmMmVjYjQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0cc073dac59824fa5cb60b902eae57f041670f5a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaI3Z-000000005Vt-3I5l
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.7]: auth-pam: fix
 build of searchandreplace() trailing text copy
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
Content-Type: multipart/mixed; boundary="===============7744189100936940951=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7744189100936940951==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mXhBTHKbCbE="; charset=UTF-8

--mXhBTHKbCbE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2412?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: auth-pam: fix build of se=
archandreplace() trailing text copy
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

auth-pam: fix build of searchandreplace() trailing t=
ext copy

The cherry-pick of a79fd623 used the master-only target pointer=
=2E Append
the trailing text with strcat() instead=2E

Change-Id: Ie84c6ab0=
1fa7a8b812b2c785b8f6bba1af2ecb45
Signed-off-by: Razvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412
Message-Id: <20261206191917=
=2E26574-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/o=
penvpn-devel@lists=2Esourceforge=2Enet/msg42514=2Ehtml
Signed-off-by: Gert =
Doering <gert@greenie=2Emuc=2Ede>
---
M src/plugins/auth-pam/utils=2Ec
1 fi=
le changed, 1 insertion(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/12/2412/2

diff --git a/src/plugins/aut=
h-pam/utils=2Ec b/src/plugins/auth-pam/utils=2Ec
index 073f47d=2E=2Eb1e3df1=
 100644
--- a/src/plugins/auth-pam/utils=2Ec
+++ b/src/plugins/auth-pam/uti=
ls=2Ec
@@ -84,7 +84,7 @@
         searching =3D scratch + strlen(searchfor)=
;
         scratch =3D strstr(searching, searchfor);
     }
-    memcpy(tar=
get, searching, strlen(searching));
+    strcat(temp, searching);
     retu=
rn strdup(temp);
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2412?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerr=
it-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
Gerrit-Change-Numbe=
r: 2412
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>

--mXhBTHKbCbE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2412?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">aut=
h-pam: fix build of searchandreplace() trailing text copy<br><br>The cherry=
-pick of a79fd623 used the master-only target pointer=2E Append<br>the trai=
ling text with strcat() instead=2E<br><br>Change-Id: Ie84c6ab01fa7a8b812b2c=
785b8f6bba1af2ecb45<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Ger=
rit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412<br>Message-Id: &lt=
;20261206191917=2E26574-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42514=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/plugins/auth-pam/utils=2Ec<br>1 file changed, 1 insertion(+), 1 dele=
tion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/12/2412/2</pre><pre style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;"><span>diff --git a/src/plugins/auth-pa=
m/utils=2Ec b/src/plugins/auth-pam/utils=2Ec</span><br><span>index 073f47d=
=2E=2Eb1e3df1 100644</span><br><span>--- a/src/plugins/auth-pam/utils=2Ec</=
span><br><span>+++ b/src/plugins/auth-pam/utils=2Ec</span><br><span>@@ -84,=
7 +84,7 @@</span><br><span>         searching =3D scratch + strlen(searchfo=
r);</span><br><span>         scratch =3D strstr(searching, searchfor);</spa=
n><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 memcpy(target, searching, strlen(searching));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    strcat(temp, searching);</span><br><span>   =
  return strdup(temp);</span><br><span> }</span><br></pre><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=3Demail">ch=
ange 2412</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"display:none"> =
Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45 </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Number: 2412 </div>
<div style=3D"displa=
y:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owne=
r: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</bod=
y></html>
--mXhBTHKbCbE=--


--===============7744189100936940951==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7744189100936940951==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7744189100936940951==--

